tempo_fase++;
// a cada 30 segundos (60fps) o intervalo diminui um pouco
intervalo_max = max(intervalo_min, 150 - (tempo_fase / 1800) * 15);