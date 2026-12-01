<script setup>
const props = defineProps({ status: { type: String, required: true } });

const labels = { pending: "In attesa", shipped: "Spedito", cancelled: "Annullato" };
</script>

<template>
  <span class="badge" :class="`badge-${props.status}`">{{ labels[props.status] ?? props.status }}</span>
</template>
