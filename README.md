# 🛒 Panier d'Achat JSP — Refactoring Scriptlets → EL/JSTL

Application web Jakarta EE (panier d'achat "Musique sans frontières") refactorisée pour remplacer les **scriptlets JSP** (code Java brut dans les pages) par **EL (Expression Language)** et **JSTL (JSP Standard Tag Library)**, conformément aux bonnes pratiques modernes.

> Projet réalisé dans le cadre du cours **Programmation d'applications web**, Techniques de l'informatique — Analyste-Programmeur.

## 📖 Description

Le projet de départ implémentait un panier d'achat fonctionnel, mais son affichage (pages JSP) mélangeait code Java brut et HTML via des scriptlets (`<% ... %>`) — une pratique aujourd'hui déconseillée car elle nuit à la lisibilité et à la séparation des responsabilités. Ce devoir consistait à **refactoriser entièrement l'affichage** pour n'utiliser que EL et JSTL, sans changer le comportement de l'application.

## 🎯 Objectifs pédagogiques

- Comprendre les limites des scriptlets JSP et les raisons de leur abandon
- Maîtriser **EL (Expression Language)** pour l'accès aux données (`${objet.propriete}`)
- Maîtriser **JSTL Core** (`<c:forEach>`, `<c:if>`) pour la logique d'affichage
- Comprendre les principes de gestion d'un panier d'achat côté serveur (session HTTP)

## 🔄 Avant / Après — exemple de refactoring

**Avant (scriptlet — `panier.jsp`) :**
```jsp
<%
 Vector buylist = (Vector) session.getAttribute("shoppingcart");
 if (buylist != null && (buylist.size() > 0)) {
%>
  <% for (int index=0; index < buylist.size(); index++) {
       CD anOrder = (CD) buylist.elementAt(index);
  %>
    <td><b><%= anOrder.getAlbum() %></b></td>
  <% } %>
<% } %>
```

**Après (EL + JSTL) :**
```jsp
<c:if test="${not empty sessionScope.shoppingcart}">
  <c:forEach var="anOrder" items="${sessionScope.shoppingcart}" varStatus="status">
    <td><b>${anOrder.album}</b></td>
  </c:forEach>
</c:if>
```

Le même refactoring a été appliqué à `Checkout.jsp`. **Note technique** : `session.invalidate()` reste en scriptlet dans `Checkout.jsp`, car cette opération n'a pas d'équivalent en JSTL pur — une limitation connue et documentée plutôt que contournée artificiellement.

## 🛠️ Technologies utilisées

- **Jakarta EE 10**
- **JSP** + **JSTL 3.0** (`jakarta.servlet.jsp.jstl`)
- **Servlets** (`HttpServlet`, gestion de session)
- **Maven** (packaging `.war`)
- **iText PDF** (génération de PDF du contenu du panier)
- Déploiement testé sur **Tomcat**

## ✅ Prérequis

- JDK 17+
- Maven 3.8+
- Un serveur d'application Jakarta EE (Tomcat 10+ recommandé, ou GlassFish/Payara)

## ⚙️ Installation

```bash
git clone https://github.com/FabriceNaoussi/jsp-jstl-shopping-cart-refactor.git
cd jsp-jstl-shopping-cart-refactor
mvn clean install
```

## ▶️ Exécution

1. Déployer le fichier `.war` généré (`target/panierAvecScriplets-1.0-SNAPSHOT.war`) sur un serveur Tomcat 10+
2. Accéder à `http://localhost:8080/panierAvecScriplets-1.0-SNAPSHOT/EShop.jsp`
3. Ajouter des CD au panier, tester la suppression, puis le checkout (génère un PDF récapitulatif)

## 📁 Structure du projet

```
jsp-jstl-shopping-cart-refactor/
├── pom.xml                                  # Configuration Maven (Jakarta EE 10, JSTL, iText)
├── src/main/
│   ├── java/com/mycompany/panieravecscriplets/
│   │   ├── ShoppingServlet_0.java           # Contrôleur : gère ADD / DELETE / CHECKOUT
│   │   └── modeles/
│   │       ├── CD.java                      # Modèle : un article du catalogue
│   │       └── Cart.java                    # Modèle : le panier
│   ├── java/vues/
│   │   └── DetailPanierPdf.java             # Génération du PDF de commande (iText)
│   ├── resources/META-INF/persistence.xml   # Unité de persistance (placeholder)
│   └── webapp/
│       ├── EShop.jsp                        # Page catalogue / ajout au panier
│       ├── panier.jsp                       # Affichage du panier (refactorisé en JSTL)
│       ├── Checkout.jsp                     # Page de confirmation (refactorisée en JSTL)
│       └── WEB-INF/web.xml                  # Configuration de l'application web
├── docs/
│   └── enonce.docx                          # Énoncé original du devoir
└── README.md
```

## ✨ Fonctionnalités

- Catalogue de CD avec ajout au panier
- Affichage dynamique du contenu du panier (article, artiste, pays, prix, quantité)
- Suppression d'un article du panier
- Passage de commande (checkout) avec calcul du total
- Génération d'un **PDF récapitulatif** de la commande (via iText)
- Gestion de session HTTP pour la persistance du panier durant la navigation

## 🧠 Concepts appris

- Différence entre scriptlets, EL et JSTL, et raisons de préférer EL/JSTL
- Pattern MVC appliqué à une application JSP/Servlet classique
- Gestion de session HTTP (`HttpSession`) pour un panier d'achat
- Génération de documents PDF côté serveur
- Configuration Maven pour un projet Jakarta EE (packaging `.war`)

## 🚀 Améliorations possibles

- Remplacer `Vector` (classe legacy Java) par `ArrayList`, plus moderne et performant
- Séparer davantage la logique métier du contrôleur `ShoppingServlet_0` (actuellement il fait à la fois routage et logique)
- Compléter `persistence.xml` pour persister le catalogue en base de données plutôt qu'en dur
- Ajouter une validation des entrées utilisateur (quantité négative, etc.)

## 📸 Captures d'écran

*Application web nécessitant un serveur — pour illustrer, ajoute des captures dans `docs/screenshots/` :*
```markdown
![Catalogue et ajout au panier](docs/screenshots/eshop.png)
![Contenu du panier](docs/screenshots/panier.png)
![Page de checkout](docs/screenshots/checkout.png)
```

---
*Projet académique — Analyste-Programmeur, Techniques de l'informatique.*
