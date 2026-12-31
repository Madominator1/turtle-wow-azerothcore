-- TurtleShop.lua : the shop window of Turtle WoW, for 3.3.5. Gold, reputation or quests, never real money.
-- The window decides nothing: it shows what the server says, and it asks. The server checks everything.

local PREFIXE = "TW_SHOP";
local CARTES = 8;
local ATTENTE = 5;		-- secondes sans réponse avant de dire « fermée »
local PAS_REMPLI, OUVERT, A_LUI, PAS_POUR_LUI = 0, 1, 2, 3;

local T = {
	TITRE = "Shop", A_PROPOS = "About", MERCI = "How it works", SOLDE = "Balance: %s", DEBLOQUER = "Unlock", QUESTION = "Unlock [%s]?", QUESTION_PRIX = "Unlock [%s] for %s?",
	PAGE = "Page %d/%d", APERCU = "Auto Preview", APERCU_AIDE = "Shows the selected item in the large preview.\n\nYou can also hold Ctrl and click.", VEDETTE = "Time-limited offer",
	A_TOI = "Collected", AUTREMENT = "See requirements", FERMEE = "The shop is closed.\nThe server did not answer.", ATTEND = "Waiting for the server...", IL_FAUT = "To unlock:", RIEN = "Nothing found.",
	DESHABILLER = "Undress", REMETTRE = "Reset", PAS_POUR_TOI = "Not available to your race or class.",
	REPONSES = { itemnotinshop = "Item is not available right now.", bagsfulloralreadyhaveitem = "You cannot receive this item. Your bags may be full.", notenoughtokens = "You don't have enough money.", needs = "You do not meet the requirements.", owned = "You already have this." },
	ERREUR = "The shop could not do this.",
	TEXTE = "No real money here, ever.\n\nEverything in this shop is unlocked by playing: gold, reputation or quests.\n\nSelect an item to see what it takes. What you already did is green, what is missing is red.\n\nGrey items are not open to you yet.\n\nThe server checks everything before giving you anything.",
};
if ( GetLocale() == "frFR" ) then
	T = {
		TITRE = "Boutique", A_PROPOS = "À propos", MERCI = "Comment ça marche", SOLDE = "Solde : %s", DEBLOQUER = "Débloquer", QUESTION = "Débloquer [%s] ?", QUESTION_PRIX = "Débloquer [%s] pour %s ?",
		PAGE = "Page %d/%d", APERCU = "Aperçu", APERCU_AIDE = "Montre l'objet choisi dans le grand aperçu.\n\nCtrl et clic font la même chose.", VEDETTE = "Offre de saison",
		A_TOI = "Possédé", AUTREMENT = "Conditions", FERMEE = "La boutique est fermée.\nLe serveur n'a pas répondu.", ATTEND = "En attente du serveur...", IL_FAUT = "Pour débloquer :", RIEN = "Rien trouvé.",
		DESHABILLER = "Déshabiller", REMETTRE = "Remettre", PAS_POUR_TOI = "Pas disponible pour votre race ou votre classe.",
		REPONSES = { itemnotinshop = "Cet article n'est pas disponible.", bagsfulloralreadyhaveitem = "Impossible de recevoir cet objet. Vos sacs sont peut-être pleins.", notenoughtokens = "Vous n'avez pas assez d'argent.", needs = "Les conditions ne sont pas remplies.", owned = "Vous l'avez déjà." },
		ERREUR = "La boutique n'a pas pu le faire.",
		TEXTE = "Jamais d'argent réel ici.\n\nTout se débloque en jouant : avec de l'or, de la réputation ou des quêtes.\n\nChoisissez un article pour voir ce qu'il faut. Ce qui est fait est en vert, ce qui manque est en rouge.\n\nLes articles gris ne vous sont pas encore ouverts.\n\nLe serveur vérifie tout avant de donner quoi que ce soit.",
	};
end

TURTLESHOP_PREVIEW = "1";		-- saved by the game (see the .toc)

TurtleShop = {};
-- L'envoi : un message d'addon à soi-même. Il part au serveur sans demander de groupe ni de guilde.
function TurtleShop.envoie(message)
	SendAddonMessage(PREFIXE, message, "WHISPER", UnitName("player"));
end

StaticPopupDialogs["TURTLESHOP_BUY"] = {
	text = "%s",
	button1 = YES,
	button2 = NO,
	OnAccept = function(self)
		TurtleShop.envoie("Buy:"..self.data);
	end,
	hideOnEscape = 1,
	timeout = 0,
	whileDead = 1,
	exclusive = 1,
};

do
	local cadre, grand = ShopFrame, ShopDressUpFrame;
	local rayons, articles, besoins, boutons, cartes = {}, {}, {}, {}, {};
	local rayon, page, choisi, attente, recu = 0, 1, nil, nil, nil;
	local dessine;
	local function voit(objet, oui)
		if ( oui ) then objet:Show(); else objet:Hide(); end
	end
	local function coupe(texte, signe)
		local liste = {};
		for mot in string.gmatch(texte..signe, "(.-)"..signe) do
			tinsert(liste, mot);
		end
		return liste;
	end

	tinsert(UISpecialFrames, "ShopFrame");
	cadre:RegisterForDrag("LeftButton");
	cadre:SetScript("OnDragStart", cadre.StartMoving);
	cadre:SetScript("OnDragStop", cadre.StopMovingOrSizing);
	cadre:EnableMouseWheel(true);
	ShopFrameTitleText:SetText(T.TITRE);
	ShopFrameAboutFrameName:SetText(T.MERCI);
	ShopFrameAboutFrameLongText:SetText(T.TEXTE);
	SetPortraitToTexture(ShopFramePortrait, "Interface\\Icons\\INV_Crate_03");
	local message = cadre:CreateFontString("ShopFrameMessage", "ARTWORK", "GameFontNormalLarge");
	message:SetPoint("CENTER", cadre, "TOPLEFT", 457, -240);
	message:SetWidth(400);

	-- ce qu'il faut, en bas du grand aperçu : Turtle n'en avait pas besoin, il n'avait qu'un prix
	local bande = CreateFrame("Frame", "ShopDressUpFrameBesoins", grand);
	bande:SetPoint("BOTTOMLEFT", 9, 42);
	bande:SetPoint("BOTTOMRIGHT", -13, 42);
	bande:SetFrameLevel(ShopDressUpModel:GetFrameLevel() + 2);
	local fond = bande:CreateTexture(nil, "BACKGROUND");
	fond:SetTexture(0, 0, 0, 0.65);
	fond:SetAllPoints();
	local ceQuil = bande:CreateFontString("ShopDressUpFrameBesoinsTexte", "ARTWORK", "GameFontHighlight");
	ceQuil:SetPoint("BOTTOMLEFT", 8, 8);
	ceQuil:SetWidth(248);
	ceQuil:SetJustifyH("LEFT");
	local grandNom = grand:CreateFontString("ShopDressUpFrameNom", "OVERLAY", "GameFontNormal");
	grandNom:SetPoint("TOP", -4, -12);
	grandNom:SetWidth(210);

	local function besoin(a)		-- les lignes « ce qu'il faut », en vert ou en rouge
		local lignes = {};
		if ( a.etat == A_LUI ) then
			return "|cff20ff20"..T.A_TOI.."|r";
		elseif ( a.etat == PAS_POUR_LUI ) then
			tinsert(lignes, "|cffff2020"..T.PAS_POUR_TOI.."|r");
		end
		tinsert(lignes, T.IL_FAUT);
		if ( a.prix > 0 ) then
			tinsert(lignes, ( GetMoney() >= a.prix and "|cff20ff20" or "|cffff2020" )..GetCoinTextureString(a.prix).."|r");
		end
		for _, b in ipairs(besoins[a.id] or {}) do
			tinsert(lignes, ( b.fait and "|cff20ff20" or "|cffff2020" )..b.texte.."|r");
		end
		return table.concat(lignes, "\n");
	end
	local function modele(m, a)		-- la créature, ou le héros qui essaie l'objet
		m:SetPosition(0, 0, 0);
		m:SetFacing(0);
		if ( a.creature > 0 ) then
			m:SetCreature(a.creature);
			m:SetFacing(a.angle);
			return true;
		elseif ( a.essai > 0 ) then
			local _, race = UnitRace("player");
			local sexe = UnitSex("player") - 1;
			local ou = select(9, GetItemInfo(a.essai));
			m:SetUnit("player");
			m:Undress();
			m:TryOn("item:"..a.essai);
			local pose = m ~= ShopDressUpModel and TurtleShop_Poses[ou or ""];
			pose = pose and ( pose[strlower(race)] or pose.human )[sexe];
			if ( pose ) then
				m:SetPosition(pose[1], pose[2], pose[3]);
				m:SetFacing(pose[5] or pose[4]);
			end
			return true;
		end
	end
	local function apercu(a)
		choisi = a;
		grand:Show();
		grandNom:SetText(a.nom);
		ceQuil:SetText(besoin(a));
		bande:SetHeight(ceQuil:GetHeight() + 16);
		voit(ShopDressUpModel, modele(ShopDressUpModel, a));
		voit(ShopDressUpFrameUndressButton, a.creature == 0 and a.essai > 0);
	end

	local function cherche()
		return strlower(strtrim(ShopFrameSearchBox:GetText()));
	end
	local function liste()
		local mot = cherche();
		if ( mot == "" ) then
			return articles[rayon] or {};
		end
		local trouves = {};
		for _, r in ipairs(rayons) do
			for _, a in ipairs(articles[r.id] or {}) do
				if ( strfind(strlower(a.nom), mot, 1, true) ) then
					tinsert(trouves, a);
				end
			end
		end
		return trouves;
	end
	local function peut(a)
		return a and a.etat == OUVERT and GetMoney() >= a.prix;
	end

	local function solde()		-- au-dessus de 100 pièces d'or, l'argent et le cuivre ne tiennent pas dans le cadre
		local m = GetMoney();
		return m >= 1000000 and m - m % 10000 or m;
	end

	function dessine()
		local tous = liste();
		local accueil = rayon == 0 and cherche() == "";
		local pages = max(1, ceil(#tous / CARTES));
		page = max(1, min(page, pages));
		message:SetText(not recu and ( attente and T.ATTEND or T.FERMEE ) or ( not accueil and #tous == 0 and T.RIEN ) or "");
		voit(ShopFrameAboutFrame, recu and accueil);
		voit(ShopFrameClaimButton, recu and not accueil);
		ShopFrameBalance:SetText(format(T.SOLDE, GetCoinTextureString(solde())));
		ShopFramePageText:SetText(format(T.PAGE, page, pages));
		for _, o in ipairs({ ShopFramePageText, ShopFramePreviousButton, ShopFrameNextButton }) do
			voit(o, recu and not accueil and pages > 1);
		end
		if ( page > 1 ) then ShopFramePreviousButton:Enable(); else ShopFramePreviousButton:Disable(); end
		if ( page < pages ) then ShopFrameNextButton:Enable(); else ShopFrameNextButton:Disable(); end
		local vu;
		for i, carte in ipairs(cartes) do
			local a = recu and not accueil and tous[( page - 1 ) * CARTES + i];
			voit(carte, a);
			carte.article = a or nil;
			if ( a ) then
				local nom, gris = carte:GetName(), a.etat == PAS_REMPLI or a.etat == PAS_POUR_LUI;
				_G[nom.."Name"]:SetText(a.nom);
				local prix = _G[nom.."Price"];
				prix:SetTextColor(1, 0.82, 0);
				if ( a.etat == A_LUI ) then
					prix:SetText(T.A_TOI);
					prix:SetTextColor(0.13, 1, 0.13);
				elseif ( a.prix > 0 ) then
					prix:SetText(GetCoinTextureString(a.prix));
					if ( GetMoney() < a.prix ) then
						prix:SetTextColor(0.9, 0.1, 0.1);
					end
				else
					prix:SetText(T.AUTREMENT);
				end
				SetDesaturation(carte:GetNormalTexture(), gris and 1 or nil);
				local teinte = gris and 0.45 or 1;
				carte:GetNormalTexture():SetVertexColor(teinte, teinte, teinte);
				voit(_G[nom.."FeaturedFrame"], a.vedette);
				local enModele = modele(carte.modele, a);
				voit(carte.modele, enModele);
				carte.modele:SetAlpha(gris and 0.6 or 1);
				voit(_G[nom.."ItemBorder"], not enModele);
				voit(_G[nom.."ItemTexture"], not enModele);
				if ( not enModele ) then
					SetPortraitToTexture(_G[nom.."ItemTexture"], GetItemIcon(a.id) or "Interface\\Icons\\INV_Misc_QuestionMark");
					SetDesaturation(_G[nom.."ItemTexture"], gris and 1 or nil);
				end
				if ( a == choisi ) then
					vu = true;
					carte:LockHighlight();
				else
					carte:UnlockHighlight();
				end
			end
		end
		if ( vu and peut(choisi) ) then ShopFrameClaimButton:Enable(); else ShopFrameClaimButton:Disable(); end
		for _, b in ipairs(boutons) do
			voit(b.choisi, recu and b:GetID() == rayon and cherche() == "");
		end
	end

	-- les rayons, à gauche
	local function boutonDuRayon(i, r)
		local b = boutons[i];
		if ( not b ) then
			b = CreateFrame("Button", "ShopFrameCategoryFrame"..i, ShopFrameCategoriesScrollFrameChild, "ShopCategoryFrameTemplate");
			b.choisi = _G["ShopFrameCategoryFrame"..i.."Selected"];
			b:SetPoint("TOPLEFT", 2, 30 - 36 * i);
			b:SetScript("OnClick", function(self)
				PlaySound("igMainMenuOptionCheckBoxOn");
				ShopFrameSearchBox:ClearFocus();
				rayon, page, choisi = self:GetID(), 1, nil;
				StaticPopup_Hide("TURTLESHOP_BUY");
				grand:Hide();
				ShopFrameSearchBox:SetText("");
				dessine();
			end);
			boutons[i] = b;
		end
		b:SetID(r.id);
		_G[b:GetName().."Name"]:SetText(r.nom);
		_G[b:GetName().."IconTexture"]:SetTexture("Interface\\AddOns\\TurtleShop\\images\\"..r.image);
		b:Show();
	end

	-- les huit cartes
	for i = 1, CARTES do
		local carte = _G["ShopFrameEntryFrame"..i];
		cartes[i] = carte;
		carte:GetNormalTexture():SetDrawLayer("BACKGROUND");
		local m = CreateFrame("DressUpModel", "ShopFrameEntryFrame"..i.."Model", carte);
		m:SetPoint("TOPLEFT", 10, -10);
		m:SetPoint("BOTTOMRIGHT", -10, 60);
		m:SetLight(1, 0, -0.3, -1, -1, 0.55, 1, 1, 1, 0.8, 1, 1, 1);
		m:EnableMouse(false);
		carte.modele = m;
		_G["ShopFrameEntryFrame"..i.."Shared"]:Hide();
		_G["ShopFrameEntryFrame"..i.."FeaturedFrame"]:EnableMouse(false);
		carte:SetScript("OnClick", function(self)
			ShopFrameSearchBox:ClearFocus();
			StaticPopup_Hide("TURTLESHOP_BUY");
			choisi = self.article;
			if ( IsControlKeyDown() or TURTLESHOP_PREVIEW == "1" ) then
				apercu(self.article);
			end
			dessine();
		end);
		carte:SetScript("OnEnter", function(self)
			local a = self.article;
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT", 10, 0);
			GameTooltip:SetText(a.nom, 1, 1, 1);
			if ( a.vedette ) then
				GameTooltip:AddLine(T.VEDETTE, 1, 0.82, 0);
			end
			if ( a.texte ~= "" and a.texte ~= a.nom ) then
				GameTooltip:AddLine(a.texte, 1, 0.82, 0, 1);
			end
			for _, l in ipairs(coupe(besoin(a), "\n")) do
				GameTooltip:AddLine(l);
			end
			GameTooltip:Show();
		end);
		carte:SetScript("OnLeave", function()
			GameTooltip:Hide();
		end);
	end

	ShopFrameClaimButton:SetText(T.DEBLOQUER);
	ShopFrameClaimButton:SetScript("OnClick", function()
		if ( not peut(choisi) ) then
			return;
		end
		local question = choisi.prix > 0 and format(T.QUESTION_PRIX, choisi.nom, GetCoinTextureString(choisi.prix)) or format(T.QUESTION, choisi.nom);
		local fenetre = StaticPopup_Show("TURTLESHOP_BUY", question);
		if ( fenetre ) then
			fenetre.data = choisi.id;
		end
	end);
	local function tourne(sens)
		ShopFrameSearchBox:ClearFocus();
		page = page + sens;
		dessine();
	end
	ShopFramePreviousButton:SetScript("OnClick", function() tourne(-1); end);
	ShopFrameNextButton:SetScript("OnClick", function() tourne(1); end);
	cadre:SetScript("OnMouseWheel", function(self, sens) tourne(-sens); end);
	ShopFrameSearchBox:SetScript("OnTextChanged", function()
		page = 1;
		dessine();
	end);
	ShopFrameAutoDressLabel:SetText(T.APERCU);
	ShopFrameAutoDressLabel:ClearAllPoints();
	ShopFrameAutoDressLabel:SetPoint("RIGHT", ShopFrameAutoDress, "LEFT", -2, 0);
	ShopFrameAutoDress:SetScript("OnClick", function(self)
		TURTLESHOP_PREVIEW = self:GetChecked() and "1" or "0";
	end);
	ShopFrameAutoDress:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT");
		GameTooltip:SetText(T.APERCU_AIDE, nil, nil, nil, nil, 1);
	end);
	ShopFrameAutoDress:SetScript("OnLeave", function() GameTooltip:Hide(); end);

	-- le grand aperçu : tourner, déplacer, approcher à la souris, comme chez Turtle
	ShopDressUpModel:SetLight(1, 0, -0.3, -1, -1, 0.55, 1, 1, 1, 0.8, 1, 1, 1);
	ShopDressUpModel:EnableMouseWheel(true);
	ShopDressUpModel:SetScript("OnMouseWheel", function(self, sens)
		local z, x, y = self:GetPosition();
		self:SetPosition(z + sens * 0.5, x, y);
	end);
	ShopDressUpModel:SetScript("OnMouseDown", function(self, bouton)
		local avantX, avantY = GetCursorPosition();
		self:SetScript("OnUpdate", function()
			local x, y = GetCursorPosition();
			if ( bouton == "LeftButton" ) then
				self:SetFacing(self:GetFacing() + ( x - avantX ) / 34);
			else
				local mz, mx, my = self:GetPosition();
				self:SetPosition(mz, mx + ( x - avantX ) / 90, my + ( y - avantY ) / 90);
			end
			avantX, avantY = x, y;
		end);
	end);
	ShopDressUpModel:SetScript("OnMouseUp", function(self) self:SetScript("OnUpdate", nil); end);
	ShopDressUpModel:SetScript("OnHide", function(self) self:SetScript("OnUpdate", nil); end);
	ShopDressUpFrameUndressButton:SetText(T.DESHABILLER);
	ShopDressUpFrameUndressButton:SetScript("OnClick", function() PlaySound("gsTitleOptionOK"); ShopDressUpModel:Undress(); end);
	ShopDressUpFrameResetButton:SetText(T.REMETTRE);
	ShopDressUpFrameResetButton:SetScript("OnClick", function()
		PlaySound("gsTitleOptionOK");
		if ( choisi ) then
			modele(ShopDressUpModel, choisi);
		end
	end);
	ShopDressUpFrameCloseButton:SetScript("OnClick", function() grand:Hide(); end);
	grand:SetScript("OnShow", function() cadre:SetWidth(985); PlaySound("igCharacterInfoOpen"); end);
	grand:SetScript("OnHide", function() cadre:SetWidth(700); PlaySound("igCharacterInfoClose"); end);

	-- le serveur parle
	local lit = {
		Categories = function(reste)
			wipe(rayons);
			wipe(articles);
			wipe(besoins);
			recu, attente = 1, nil;
			boutonDuRayon(1, { id = 0, nom = T.A_PROPOS, image = "about" });
			for _, mot in ipairs(coupe(reste, ";")) do
				local id, nom, image = strmatch(mot, "^(%d+)=%d+=(.-)=(%w+)$");
				if ( id ) then
					local r = { id = tonumber(id), nom = nom, image = image };
					tinsert(rayons, r);
					boutonDuRayon(#rayons + 1, r);
					TurtleShop.envoie("Entries:"..id);
				end
			end
			for i = #rayons + 2, #boutons do
				boutons[i]:Hide();
			end
		end,
		Entries = function(reste)
			local m = coupe(reste, "=");
			local r = tonumber(m[1]);
			if ( not r ) then
				return;
			elseif ( m[2] == "start" ) then
				articles[r] = {};
			elseif ( m[2] ~= "end" and #m >= 14 and tonumber(m[6]) ) then
				local n = function(i) return tonumber(m[i]) or 0; end
				local a = { nom = m[3], prix = n(4), texte = m[5], id = n(6), creature = n(7), essai = n(8), x = n(9), y = n(10), z = n(11), angle = n(12), vedette = n(13) > 0, etat = n(14) };
				articles[r] = articles[r] or {};
				tinsert(articles[r], a);
				besoins[a.id] = nil;
				if ( choisi and choisi.id == a.id ) then
					choisi = a;
				end
			elseif ( m[2] == "end" and choisi and grand:IsShown() ) then
				apercu(choisi);
			end
		end,
		Needs = function(reste)
			local id, fait, texte = strmatch(reste, "^(%d+)=([01])=(.+)$");
			if ( id ) then
				id = tonumber(id);
				besoins[id] = besoins[id] or {};
				tinsert(besoins[id], { fait = fait == "1", texte = texte });
			end
		end,
		BuyResult = function(reste)
			if ( reste ~= "ok" ) then
				UIErrorsFrame:AddMessage(T.REPONSES[reste] or T.ERREUR, 1, 0.1, 0.1);
			end
			for _, r in ipairs(rayons) do		-- redemander : le serveur seul sait ce qui a changé
				TurtleShop.envoie("Entries:"..r.id);
			end
		end,
	};
	cadre:RegisterEvent("CHAT_MSG_ADDON");
	cadre:RegisterEvent("PLAYER_MONEY");
	cadre:SetScript("OnEvent", function(self, evenement, prefixe, texte, _, auteur)
		if ( evenement == "CHAT_MSG_ADDON" ) then
			if ( prefixe ~= PREFIXE or auteur ~= UnitName("player") ) then
				return;		-- un autre joueur ne peut pas remplir la boutique
			end
			local mot, reste = strmatch(texte or "", "^(%a+):(.*)$");
			if ( not mot or not lit[mot] ) then
				return;		-- nos propres demandes, si elles reviennent
			end
			if ( not ( mot == "Entries" and not strfind(reste, "=") ) ) then
				lit[mot](reste);
			end
		end
		if ( self:IsShown() ) then
			dessine();
		end
	end);
	cadre:SetScript("OnShow", function()
		PlaySound("igCharacterInfoOpen");
		for i, b in ipairs(boutons) do b:Hide(); end
		ShopFrameAutoDress:SetChecked(TURTLESHOP_PREVIEW == "1" and 1 or nil);
		rayon, page, choisi, recu, attente = 0, 1, nil, nil, 0;
		ShopFrameSearchBox:SetText("");
		dessine();
		TurtleShop.envoie("Categories");
	end);
	cadre:SetScript("OnUpdate", function(self, passe)
		if ( attente ) then
			attente = attente + passe;
			if ( attente >= ATTENTE ) then
				attente = nil;
				dessine();
			end
		end
	end);
	cadre:SetScript("OnHide", function()
		grand:Hide();
		StaticPopup_Hide("TURTLESHOP_BUY");
		PlaySound("igCharacterInfoClose");
	end);
	cadre:SetScript("OnMouseUp", function() ShopFrameSearchBox:ClearFocus(); end);

	SLASH_TURTLESHOP1 = "/shop";
	SLASH_TURTLESHOP2 = "/boutique";
	SlashCmdList["TURTLESHOP"] = function()
		voit(cadre, not cadre:IsShown());
	end

	-- the « Shop » button of the Escape menu, just above Logout
	local bouton = CreateFrame("Button", "GameMenuButtonTurtleShop", GameMenuFrame, "GameMenuButtonTemplate");
	bouton:SetText(T.TITRE);
	bouton:SetScript("OnClick", function()
		PlaySound("igMainMenuOption");
		HideUIPanel(GameMenuFrame);
		cadre:Show();
	end);
	local _, avant = GameMenuButtonLogout:GetPoint();
	bouton:SetPoint("TOP", avant or GameMenuButtonMacros, "BOTTOM", 0, -1);
	GameMenuButtonLogout:SetPoint("TOP", bouton, "BOTTOM", 0, -16);
	GameMenuFrame:SetHeight(GameMenuFrame:GetHeight() + 24);
end