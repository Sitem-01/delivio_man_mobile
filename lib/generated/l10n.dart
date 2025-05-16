// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Full name`
  String get nom_et_prenom {
    return Intl.message(
      'Full name',
      name: 'nom_et_prenom',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get telephone {
    return Intl.message(
      'Phone',
      name: 'telephone',
      desc: '',
      args: [],
    );
  }

  /// `Preferred language`
  String get langue_preferee {
    return Intl.message(
      'Preferred language',
      name: 'langue_preferee',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get mot_de_passe {
    return Intl.message(
      'Password',
      name: 'mot_de_passe',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get connexion {
    return Intl.message(
      'Login',
      name: 'connexion',
      desc: '',
      args: [],
    );
  }

  /// `Please fill in all fields!`
  String get remplir_champs {
    return Intl.message(
      'Please fill in all fields!',
      name: 'remplir_champs',
      desc: '',
      args: [],
    );
  }

  /// `Email is invalid`
  String get email_invalide {
    return Intl.message(
      'Email is invalid',
      name: 'email_invalide',
      desc: '',
      args: [],
    );
  }

  /// `Please enter numbers only !`
  String get chiffres_uniquement {
    return Intl.message(
      'Please enter numbers only !',
      name: 'chiffres_uniquement',
      desc: '',
      args: [],
    );
  }

  /// `Password must contain at least 8 characters, one uppercase letter, one number and one special character`
  String get mdp_complexite {
    return Intl.message(
      'Password must contain at least 8 characters, one uppercase letter, one number and one special character',
      name: 'mdp_complexite',
      desc: '',
      args: [],
    );
  }

  /// `Validate`
  String get valider {
    return Intl.message(
      'Validate',
      name: 'valider',
      desc: '',
      args: [],
    );
  }

  /// `Email / Telephone`
  String get email_tel {
    return Intl.message(
      'Email / Telephone',
      name: 'email_tel',
      desc: '',
      args: [],
    );
  }

  /// `Selected language`
  String get langue {
    return Intl.message(
      'Selected language',
      name: 'langue',
      desc: '',
      args: [],
    );
  }

  /// `Thank you for your information, please.`
  String get merci_login {
    return Intl.message(
      'Thank you for your information, please.',
      name: 'merci_login',
      desc: '',
      args: [],
    );
  }

  /// `No restaurant found`
  String get aucun_restaurant_trouve {
    return Intl.message(
      'No restaurant found',
      name: 'aucun_restaurant_trouve',
      desc: '',
      args: [],
    );
  }

  /// `Welcome !`
  String get welcome {
    return Intl.message(
      'Welcome !',
      name: 'welcome',
      desc: '',
      args: [],
    );
  }

  /// `Email required !`
  String get email_obligatoire {
    return Intl.message(
      'Email required !',
      name: 'email_obligatoire',
      desc: '',
      args: [],
    );
  }

  /// `Password required!`
  String get mdp_obligatoire {
    return Intl.message(
      'Password required!',
      name: 'mdp_obligatoire',
      desc: '',
      args: [],
    );
  }

  /// `Free`
  String get gratuit {
    return Intl.message(
      'Free',
      name: 'gratuit',
      desc: '',
      args: [],
    );
  }

  /// `20-30min`
  String get min {
    return Intl.message(
      '20-30min',
      name: 'min',
      desc: '',
      args: [],
    );
  }

  /// `French`
  String get francais {
    return Intl.message(
      'French',
      name: 'francais',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get anglais {
    return Intl.message(
      'English',
      name: 'anglais',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabe {
    return Intl.message(
      'Arabic',
      name: 'arabe',
      desc: '',
      args: [],
    );
  }

  /// `Order in one click`
  String get commande_en_un_clic {
    return Intl.message(
      'Order in one click',
      name: 'commande_en_un_clic',
      desc: '',
      args: [],
    );
  }

  /// `Choose your favorite dish and order easily.`
  String get choisissez_votre_plat {
    return Intl.message(
      'Choose your favorite dish and order easily.',
      name: 'choisissez_votre_plat',
      desc: '',
      args: [],
    );
  }

  /// `Fast delivery`
  String get livraison_rapide {
    return Intl.message(
      'Fast delivery',
      name: 'livraison_rapide',
      desc: '',
      args: [],
    );
  }

  /// `A delivery person near you will pick up your order.`
  String get livreur_proche {
    return Intl.message(
      'A delivery person near you will pick up your order.',
      name: 'livreur_proche',
      desc: '',
      args: [],
    );
  }

  /// `Suivant`
  String get suivant {
    return Intl.message(
      'Suivant',
      name: 'suivant',
      desc: '',
      args: [],
    );
  }

  /// `Pass`
  String get passer {
    return Intl.message(
      'Pass',
      name: 'passer',
      desc: '',
      args: [],
    );
  }

  /// `Forgot your password ?\nPlease enter your email address to initiate the reset.`
  String get saisie_email {
    return Intl.message(
      'Forgot your password ?\nPlease enter your email address to initiate the reset.',
      name: 'saisie_email',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get adresse_email {
    return Intl.message(
      'Email address',
      name: 'adresse_email',
      desc: '',
      args: [],
    );
  }

  /// `Please enter an address`
  String get entrer_adresse {
    return Intl.message(
      'Please enter an address',
      name: 'entrer_adresse',
      desc: '',
      args: [],
    );
  }

  /// `Suggestions :`
  String get suggestions {
    return Intl.message(
      'Suggestions :',
      name: 'suggestions',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password!`
  String get confirmation_mot_de_passe_obligatoire {
    return Intl.message(
      'Please confirm your password!',
      name: 'confirmation_mot_de_passe_obligatoire',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match!`
  String get mots_de_passe_non_identiques {
    return Intl.message(
      'Passwords do not match!',
      name: 'mots_de_passe_non_identiques',
      desc: '',
      args: [],
    );
  }

  /// `Welcome !`
  String get bienvenue {
    return Intl.message(
      'Welcome !',
      name: 'bienvenue',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your information.`
  String get saisir_infos {
    return Intl.message(
      'Please enter your information.',
      name: 'saisir_infos',
      desc: '',
      args: [],
    );
  }

  /// `Forgot password?`
  String get mdp_oublie {
    return Intl.message(
      'Forgot password?',
      name: 'mdp_oublie',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get pas_de_compte {
    return Intl.message(
      'Don\'t have an account?',
      name: 'pas_de_compte',
      desc: '',
      args: [],
    );
  }

  /// `Create now`
  String get creer_compte {
    return Intl.message(
      'Create now',
      name: 'creer_compte',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password !`
  String get mdp_incorrect {
    return Intl.message(
      'Incorrect password !',
      name: 'mdp_incorrect',
      desc: '',
      args: [],
    );
  }

  /// `You order, we scan, it's delivered in a flash !`
  String get slogan_livraison {
    return Intl.message(
      'You order, we scan, it\'s delivered in a flash !',
      name: 'slogan_livraison',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get commencer {
    return Intl.message(
      'Start',
      name: 'commencer',
      desc: '',
      args: [],
    );
  }

  /// `Reset password`
  String get reinit_mdp {
    return Intl.message(
      'Reset password',
      name: 'reinit_mdp',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get chercher {
    return Intl.message(
      'Search',
      name: 'chercher',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your new password`
  String get saisir_nouveau_mdp {
    return Intl.message(
      'Please enter your new password',
      name: 'saisir_nouveau_mdp',
      desc: '',
      args: [],
    );
  }

  /// `New password`
  String get nouveau_mdp {
    return Intl.message(
      'New password',
      name: 'nouveau_mdp',
      desc: '',
      args: [],
    );
  }

  /// `Confirm new password`
  String get confirmer_mdp {
    return Intl.message(
      'Confirm new password',
      name: 'confirmer_mdp',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get envoyer {
    return Intl.message(
      'Send',
      name: 'envoyer',
      desc: '',
      args: [],
    );
  }

  /// `Enter verification code`
  String get code_verification {
    return Intl.message(
      'Enter verification code',
      name: 'code_verification',
      desc: '',
      args: [],
    );
  }

  /// `Enter the 6-digit code sent to alexfox@gmail.com`
  String get inserer_code {
    return Intl.message(
      'Enter the 6-digit code sent to alexfox@gmail.com',
      name: 'inserer_code',
      desc: '',
      args: [],
    );
  }

  /// `Invalid code. You can try again.`
  String get code_invalide {
    return Intl.message(
      'Invalid code. You can try again.',
      name: 'code_invalide',
      desc: '',
      args: [],
    );
  }

  /// `Resend code`
  String get renvoyer_code {
    return Intl.message(
      'Resend code',
      name: 'renvoyer_code',
      desc: '',
      args: [],
    );
  }

  /// `Sort by`
  String get trier_par {
    return Intl.message(
      'Sort by',
      name: 'trier_par',
      desc: '',
      args: [],
    );
  }

  /// `Hi !`
  String get salut {
    return Intl.message(
      'Hi !',
      name: 'salut',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your address to discover the best restaurants near you`
  String get saisir_adresse {
    return Intl.message(
      'Please enter your address to discover the best restaurants near you',
      name: 'saisir_adresse',
      desc: '',
      args: [],
    );
  }

  /// `Around me`
  String get autour_de_moi {
    return Intl.message(
      'Around me',
      name: 'autour_de_moi',
      desc: '',
      args: [],
    );
  }

  /// `Top rated`
  String get meilleure_note {
    return Intl.message(
      'Top rated',
      name: 'meilleure_note',
      desc: '',
      args: [],
    );
  }

  /// `Promotion`
  String get promotion {
    return Intl.message(
      'Promotion',
      name: 'promotion',
      desc: '',
      args: [],
    );
  }

  /// `Oops ! No restaurants near your address listed on Delivio`
  String get aucun_restaurant {
    return Intl.message(
      'Oops ! No restaurants near your address listed on Delivio',
      name: 'aucun_restaurant',
      desc: '',
      args: [],
    );
  }

  /// `Report a problem`
  String get signaler_probleme {
    return Intl.message(
      'Report a problem',
      name: 'signaler_probleme',
      desc: '',
      args: [],
    );
  }

  /// `seconds  plural one Please wait 1 second before requesting a new verification code other Please wait  seconds before requesting a new verification code`
  String get cooldown_wait_text {
    return Intl.message(
      'seconds  plural one Please wait 1 second before requesting a new verification code other Please wait  seconds before requesting a new verification code',
      name: 'cooldown_wait_text',
      desc: '',
      args: [],
    );
  }

  /// `Add an image (optional)`
  String get ajouter_une_image_description {
    return Intl.message(
      'Add an image (optional)',
      name: 'ajouter_une_image_description',
      desc: '',
      args: [],
    );
  }

  /// `Your complaint has been sent!\nWe will review it and contact you in the shortest possible time.`
  String get reclamation_envoyee_description {
    return Intl.message(
      'Your complaint has been sent!\nWe will review it and contact you in the shortest possible time.',
      name: 'reclamation_envoyee_description',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message(
      'OK',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `Welcome to HQ,`
  String get bienvenue_chez_le_qg {
    return Intl.message(
      'Welcome to HQ,',
      name: 'bienvenue_chez_le_qg',
      desc: '',
      args: [],
    );
  }

  /// `What would you like?`
  String get qu_est_ce_qui_vous_ferait_plaisir {
    return Intl.message(
      'What would you like?',
      name: 'qu_est_ce_qui_vous_ferait_plaisir',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get recherche_hint {
    return Intl.message(
      'Search',
      name: 'recherche_hint',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get categories {
    return Intl.message(
      'Categories',
      name: 'categories',
      desc: '',
      args: [],
    );
  }

  /// `Weekly offer`
  String get offre_de_semaine {
    return Intl.message(
      'Weekly offer',
      name: 'offre_de_semaine',
      desc: '',
      args: [],
    );
  }

  /// `Notification tapped!`
  String get notification_tap {
    return Intl.message(
      'Notification tapped!',
      name: 'notification_tap',
      desc: '',
      args: [],
    );
  }

  /// `No notification`
  String get aucune_notification {
    return Intl.message(
      'No notification',
      name: 'aucune_notification',
      desc: '',
      args: [],
    );
  }

  /// `Order confirmed`
  String get commande_confirmee {
    return Intl.message(
      'Order confirmed',
      name: 'commande_confirmee',
      desc: '',
      args: [],
    );
  }

  /// `The restaurant has accepted your order and is preparing your meal`
  String get commande_description {
    return Intl.message(
      'The restaurant has accepted your order and is preparing your meal',
      name: 'commande_description',
      desc: '',
      args: [],
    );
  }

  /// `Error :`
  String get erreur {
    return Intl.message(
      'Error :',
      name: 'erreur',
      desc: '',
      args: [],
    );
  }

  /// `Add a product`
  String get ajouter_un_produit {
    return Intl.message(
      'Add a product',
      name: 'ajouter_un_produit',
      desc: '',
      args: [],
    );
  }

  /// `Product added!`
  String get produit_ajoute {
    return Intl.message(
      'Product added!',
      name: 'produit_ajoute',
      desc: '',
      args: [],
    );
  }

  /// `Add Product`
  String get ajouter_produit {
    return Intl.message(
      'Add Product',
      name: 'ajouter_produit',
      desc: '',
      args: [],
    );
  }

  /// `Your cart is empty.`
  String get panier_vide {
    return Intl.message(
      'Your cart is empty.',
      name: 'panier_vide',
      desc: '',
      args: [],
    );
  }

  /// `Cart`
  String get panier {
    return Intl.message(
      'Cart',
      name: 'panier',
      desc: '',
      args: [],
    );
  }

  /// `Price:`
  String get prix {
    return Intl.message(
      'Price:',
      name: 'prix',
      desc: '',
      args: [],
    );
  }

  /// `Delivery:`
  String get livraison {
    return Intl.message(
      'Delivery:',
      name: 'livraison',
      desc: '',
      args: [],
    );
  }

  /// `Total:`
  String get total {
    return Intl.message(
      'Total:',
      name: 'total',
      desc: '',
      args: [],
    );
  }

  /// `Order`
  String get commander {
    return Intl.message(
      'Order',
      name: 'commander',
      desc: '',
      args: [],
    );
  }

  /// `No archived order.`
  String get aucune_commande_archivee {
    return Intl.message(
      'No archived order.',
      name: 'aucune_commande_archivee',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get toutes {
    return Intl.message(
      'All',
      name: 'toutes',
      desc: '',
      args: [],
    );
  }

  /// `No ongoing order.`
  String get aucune_commande_en_cours {
    return Intl.message(
      'No ongoing order.',
      name: 'aucune_commande_en_cours',
      desc: '',
      args: [],
    );
  }

  /// `Ongoing order`
  String get commande_en_cours {
    return Intl.message(
      'Ongoing order',
      name: 'commande_en_cours',
      desc: '',
      args: [],
    );
  }

  /// `How would you rate your experience with this restaurant?`
  String get comment_evalueriez_votre_experience {
    return Intl.message(
      'How would you rate your experience with this restaurant?',
      name: 'comment_evalueriez_votre_experience',
      desc: '',
      args: [],
    );
  }

  /// `Would you like to confirm your rating?`
  String get voulez_vous_confirmer_votre_evaluation {
    return Intl.message(
      'Would you like to confirm your rating?',
      name: 'voulez_vous_confirmer_votre_evaluation',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirmer {
    return Intl.message(
      'Confirm',
      name: 'confirmer',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get annuler {
    return Intl.message(
      'Cancel',
      name: 'annuler',
      desc: '',
      args: [],
    );
  }

  /// `Favorite Fast Food`
  String get fast_food_prefere {
    return Intl.message(
      'Favorite Fast Food',
      name: 'fast_food_prefere',
      desc: '',
      args: [],
    );
  }

  /// `No favorite fast food for now`
  String get aucun_fast_food_favori {
    return Intl.message(
      'No favorite fast food for now',
      name: 'aucun_fast_food_favori',
      desc: '',
      args: [],
    );
  }

  /// `Favorite Restaurants`
  String get restaurants_prefere {
    return Intl.message(
      'Favorite Restaurants',
      name: 'restaurants_prefere',
      desc: '',
      args: [],
    );
  }

  /// `No favorite restaurant for now`
  String get aucun_restaurant_favori {
    return Intl.message(
      'No favorite restaurant for now',
      name: 'aucun_restaurant_favori',
      desc: '',
      args: [],
    );
  }

  /// `🚨 Error in listener:`
  String get erreur_listener {
    return Intl.message(
      '🚨 Error in listener:',
      name: 'erreur_listener',
      desc: '',
      args: [],
    );
  }

  /// `Enable location`
  String get activer_localisation {
    return Intl.message(
      'Enable location',
      name: 'activer_localisation',
      desc: '',
      args: [],
    );
  }

  /// `This feature requires access to your location. Please enable location to continue.`
  String get permission_localisation_message {
    return Intl.message(
      'This feature requires access to your location. Please enable location to continue.',
      name: 'permission_localisation_message',
      desc: '',
      args: [],
    );
  }

  /// `No menu available`
  String get aucun_menu_disponible {
    return Intl.message(
      'No menu available',
      name: 'aucun_menu_disponible',
      desc: '',
      args: [],
    );
  }

  /// `Add to cart`
  String get ajouter_au_panier {
    return Intl.message(
      'Add to cart',
      name: 'ajouter_au_panier',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load product.`
  String get erreur_chargement_produit {
    return Intl.message(
      'Failed to load product.',
      name: 'erreur_chargement_produit',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get chargement {
    return Intl.message(
      'Loading...',
      name: 'chargement',
      desc: '',
      args: [],
    );
  }

  /// `Save changes`
  String get enregistrer_les_modifications {
    return Intl.message(
      'Save changes',
      name: 'enregistrer_les_modifications',
      desc: '',
      args: [],
    );
  }

  /// `Discard changes`
  String get abandonner_les_modifications {
    return Intl.message(
      'Discard changes',
      name: 'abandonner_les_modifications',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get deconnexion {
    return Intl.message(
      'Logout',
      name: 'deconnexion',
      desc: '',
      args: [],
    );
  }

  /// `Delete account`
  String get supprimer_le_compte {
    return Intl.message(
      'Delete account',
      name: 'supprimer_le_compte',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the deletion of your account?`
  String get confirmer_suppression_compte {
    return Intl.message(
      'Confirm the deletion of your account?',
      name: 'confirmer_suppression_compte',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get supprimer {
    return Intl.message(
      'Delete',
      name: 'supprimer',
      desc: '',
      args: [],
    );
  }

  /// `Claim sent`
  String get reclamation_envoyee {
    return Intl.message(
      'Claim sent',
      name: 'reclamation_envoyee',
      desc: '',
      args: [],
    );
  }

  /// `Your claim has been sent successfully!\nWe will review it and contact you as soon as possible.`
  String get reclamation_envoyee_message {
    return Intl.message(
      'Your claim has been sent successfully!\nWe will review it and contact you as soon as possible.',
      name: 'reclamation_envoyee_message',
      desc: '',
      args: [],
    );
  }

  /// `Report a problem`
  String get signaler_un_probleme {
    return Intl.message(
      'Report a problem',
      name: 'signaler_un_probleme',
      desc: '',
      args: [],
    );
  }

  /// `What is your issue?`
  String get quel_est_votre_probleme {
    return Intl.message(
      'What is your issue?',
      name: 'quel_est_votre_probleme',
      desc: '',
      args: [],
    );
  }

  /// `Please select at least one problem.`
  String get selectionner_un_probleme {
    return Intl.message(
      'Please select at least one problem.',
      name: 'selectionner_un_probleme',
      desc: '',
      args: [],
    );
  }

  /// `Gallery`
  String get galerie {
    return Intl.message(
      'Gallery',
      name: 'galerie',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message(
      'Camera',
      name: 'camera',
      desc: '',
      args: [],
    );
  }

  /// `Add a comment`
  String get ajouter_un_commentaire {
    return Intl.message(
      'Add a comment',
      name: 'ajouter_un_commentaire',
      desc: '',
      args: [],
    );
  }

  /// `Add an image`
  String get ajouter_une_image {
    return Intl.message(
      'Add an image',
      name: 'ajouter_une_image',
      desc: '',
      args: [],
    );
  }

  /// `Click to add an image`
  String get cliquer_ajouter_image {
    return Intl.message(
      'Click to add an image',
      name: 'cliquer_ajouter_image',
      desc: '',
      args: [],
    );
  }

  /// `Late delivery`
  String get livraison_en_retard {
    return Intl.message(
      'Late delivery',
      name: 'livraison_en_retard',
      desc: '',
      args: [],
    );
  }

  /// `Delivery person's behavior`
  String get comportement_livreur {
    return Intl.message(
      'Delivery person\'s behavior',
      name: 'comportement_livreur',
      desc: '',
      args: [],
    );
  }

  /// `Meal quality`
  String get qualite_repas {
    return Intl.message(
      'Meal quality',
      name: 'qualite_repas',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient portions`
  String get portions_insuffisantes {
    return Intl.message(
      'Insufficient portions',
      name: 'portions_insuffisantes',
      desc: '',
      args: [],
    );
  }

  /// `Incomplete order`
  String get commande_incomplete {
    return Intl.message(
      'Incomplete order',
      name: 'commande_incomplete',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get autre {
    return Intl.message(
      'Other',
      name: 'autre',
      desc: '',
      args: [],
    );
  }

  /// `Please wait`
  String get wait {
    return Intl.message(
      'Please wait',
      name: 'wait',
      desc: '',
      args: [],
    );
  }

  /// `Oops! No restaurants near your address are listed on Delivio`
  String get aucun_restaurant_proche {
    return Intl.message(
      'Oops! No restaurants near your address are listed on Delivio',
      name: 'aucun_restaurant_proche',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get ressayer {
    return Intl.message(
      'Retry',
      name: 'ressayer',
      desc: '',
      args: [],
    );
  }

  /// `My profile`
  String get mon_profil {
    return Intl.message(
      'My profile',
      name: 'mon_profil',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get commandes {
    return Intl.message(
      'Orders',
      name: 'commandes',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get favoris {
    return Intl.message(
      'Favorites',
      name: 'favoris',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to remove the restaurant `
  String get retirer_restaurant {
    return Intl.message(
      'Do you want to remove the restaurant ',
      name: 'retirer_restaurant',
      desc: '',
      args: [],
    );
  }

  /// `from your favorites list ?`
  String get from_favoris {
    return Intl.message(
      'from your favorites list ?',
      name: 'from_favoris',
      desc: '',
      args: [],
    );
  }

  /// `Remove`
  String get retirer {
    return Intl.message(
      'Remove',
      name: 'retirer',
      desc: '',
      args: [],
    );
  }

  /// `closed`
  String get ferme {
    return Intl.message(
      'closed',
      name: 'ferme',
      desc: '',
      args: [],
    );
  }

  /// `No rating`
  String get aucune_note {
    return Intl.message(
      'No rating',
      name: 'aucune_note',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load the menu`
  String get erreur_chargement_menu {
    return Intl.message(
      'Failed to load the menu',
      name: 'erreur_chargement_menu',
      desc: '',
      args: [],
    );
  }

  /// `no command`
  String get aucune_commande {
    return Intl.message(
      'no command',
      name: 'aucune_commande',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get fermer {
    return Intl.message(
      'Close',
      name: 'fermer',
      desc: '',
      args: [],
    );
  }

  /// ``
  String get taped {
    return Intl.message(
      '',
      name: 'taped',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'fr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
