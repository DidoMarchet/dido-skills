<script setup>
import { ref, watch } from "vue";
import { useRoute, useRouter } from "vue-router";
import { listOrders } from "../api/orders.js";
import StatusBadge from "../components/StatusBadge.vue";

const route = useRoute();
const router = useRouter();

const orders = ref([]);
const pages = ref(1);
const isLoading = ref(false);
const loadError = ref("");
const search = ref(route.query.q ?? "");

const load = async () => {
  isLoading.value = true;
  loadError.value = "";
  try {
    const result = await listOrders({ page: Number(route.query.page ?? 1), q: route.query.q });
    orders.value = result.items;
    pages.value = result.pages;
  } catch {
    loadError.value = "Ordini non caricati. Riprova tra poco.";
  } finally {
    isLoading.value = false;
  }
};

// La ricerca e la pagina stanno nell'URL: un link si può mandare a un collega.
const goTo = (query) => router.push({ query: { ...route.query, ...query } });

const submitSearch = () => goTo({ q: search.value || undefined, page: undefined });

watch(() => route.query, load, { immediate: true });
</script>

<template>
  <h1>Ordini</h1>
  <form class="filters" @submit.prevent="submitSearch">
    <label>
      Cerca
      <input v-model="search" type="search" name="q" placeholder="Cliente o numero" />
    </label>
    <button type="submit">Cerca</button>
  </form>

  <p v-if="loadError" class="error" role="alert">{{ loadError }}</p>
  <p v-else-if="isLoading">Caricamento…</p>
  <p v-else-if="!orders.length">Nessun ordine.</p>
  <table v-else class="orders">
    <thead>
      <tr>
        <th>Numero</th>
        <th>Cliente</th>
        <th>Stato</th>
        <th>Consegna</th>
      </tr>
    </thead>
    <tbody>
      <tr v-for="order in orders" :key="order.id">
        <td><RouterLink :to="`/orders/${order.id}`">{{ order.number }}</RouterLink></td>
        <td>{{ order.customer }}</td>
        <td><StatusBadge :status="order.status" /></td>
        <td>{{ order.deliveryDate ?? "—" }}</td>
      </tr>
    </tbody>
  </table>

  <nav v-if="pages > 1" class="pager" aria-label="Pagine">
    <button type="button" :disabled="Number(route.query.page ?? 1) <= 1" @click="goTo({ page: Number(route.query.page ?? 1) - 1 })">
      Precedente
    </button>
    <span>Pagina {{ route.query.page ?? 1 }} di {{ pages }}</span>
    <button type="button" :disabled="Number(route.query.page ?? 1) >= pages" @click="goTo({ page: Number(route.query.page ?? 1) + 1 })">
      Successiva
    </button>
  </nav>
</template>
