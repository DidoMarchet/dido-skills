import { createRouter, createWebHistory } from "vue-router";
import OrderEdit from "./views/OrderEdit.vue";
import OrdersList from "./views/OrdersList.vue";

export const routes = [
  { path: "/", redirect: "/orders" },
  { path: "/orders", component: OrdersList },
  { path: "/orders/:id", component: OrderEdit, props: true },
];

export const router = createRouter({ history: createWebHistory(), routes });
