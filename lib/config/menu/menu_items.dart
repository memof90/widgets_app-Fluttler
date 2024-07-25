import 'package:flutter/material.dart' show IconData, Icons;

class MenuItem {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItem(
      {required this.title,
      required this.subTitle,
      required this.link,
      required this.icon});
}

const appMenuItems = <MenuItem>[
  MenuItem(
      title: "Buttons",
      subTitle: "Many buttons in Fluttler",
      link: "/buttons",
      icon: Icons.smart_button_outlined),
  MenuItem(
      title: "Cards",
      subTitle: "Container estilizado",
      link: "/cards",
      icon: Icons.credit_card),
  MenuItem(
      title: "Progreess Indicators",
      subTitle: "General and controls",
      link: "/progress",
      icon: Icons.refresh_rounded),
  MenuItem(
      title: "Snackbars and Dialogs",
      subTitle: "Indicators in screens",
      link: "/snackbar",
      icon: Icons.info_outline),
  MenuItem(
      title: "Animated container",
      subTitle: "Stateful widget animated",
      link: "/animated",
      icon: Icons.check_box_outline_blank_rounded),
  MenuItem(
      title: "UI controls + Titles",
      subTitle: "Una serie de controles de Fluttler",
      link: "/controls",
      icon: Icons.card_travel_rounded),
  MenuItem(
      title: "Introducción to aplication",
      subTitle: "little turotial to application",
      link: "/tutorial",
      icon: Icons.accessible_rounded),
  MenuItem(
      title: "Infinity ScrollView",
      subTitle: "Learn to create infinity scrollView",
      link: "/infinity",
      icon: Icons.screenshot_outlined),
  MenuItem(
      title: "Riverpod counter",
      subTitle: "Learn manage state with riverpod",
      link: "/counter",
      icon: Icons.countertops),
  MenuItem(
      title: "Theme Chager whit Riverpod",
      subTitle: "Learn manage state with riverpod",
      link: "/theme_changer",
      icon: Icons.color_lens),
];
