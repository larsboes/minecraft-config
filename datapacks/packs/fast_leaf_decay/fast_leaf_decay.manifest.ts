export interface LeafDecayConfig {
  /** Half-width of the cleared box around the broken log; the box reaches 4 blocks higher. */
  decayRadius: number;
  /** Ticks after the break at which decayed leaves are cleared. */
  pulseTicks: number[];
}

export const LEAF_DECAY_CONFIG: LeafDecayConfig = {
  decayRadius: 7,
  pulseTicks: [20, 40, 80],
};
