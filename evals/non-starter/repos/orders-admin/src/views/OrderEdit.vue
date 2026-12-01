<script setup>
import { ref, watch } from "vue";
import { useRouter } from "vue-router";
import { getOrder, updateOrder } from "../api/orders.js";
import StatusBadge from "../components/StatusBadge.vue";

const props = defineProps({ id: { type: String, required: true } });
const router = useRouter();

const order = ref(null);
const notes = ref("");
const deliveryDate = ref("");
const isSaving = ref(false);
const saveError = ref("");

const load = async () => {
  order.value = await getOrder(props.id);
  notes.value = order.value.notes ?? "";
  deliveryDate.value = order.value.deliveryDate ?? "";
};

const save = async () => {
  isSaving.value = true;
  saveError.value = "";
  try {
    await updateOrder(props.id, { notes: notes.value, deliveryDate: deliveryDate.value || null });
    router.push("/orders");
  } catch {
    saveError.value = "Modifiche non salvate. Riprova.";
  } finally {
    isSaving.value = false;
  }
};

watch(() => props.id, load, { immediate: true });
</script>

<template>
  <p v-if="!order">Caricamento…</p>
  <form v-else class="order-form" @submit.prevent="save">
    <h1>Ordine {{ order.number }} <StatusBadge :status="order.status" /></h1>
    <p>{{ order.customer }}</p>
    <label>
      Data di consegna
      <input v-model="deliveryDate" type="date" name="deliveryDate" />
    </label>
    <label>
      Note per il magazzino
      <textarea v-model="notes" name="notes" rows="6"></textarea>
    </label>
    <p v-if="saveError" class="error" role="alert">{{ saveError }}</p>
    <div class="actions">
      <RouterLink to="/orders">Annulla</RouterLink>
      <button type="submit" :disabled="isSaving">Salva</button>
    </div>
  </form>
</template>
