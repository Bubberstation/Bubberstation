// THIS IS A BUBBER UI FILE
import {
  CheckboxInput,
  type Feature,
  FeatureColorInput,
  type FeatureNumeric,
  FeatureSliderInput,
  type FeatureToggle,
} from '../../base';

export const holo_color: Feature<string> = {
  name: 'Holosynth Color',
  component: FeatureColorInput,
};

export const holo_transparency: FeatureNumeric = {
  name: 'Holosynth Transparency',
  description:
    'How solid your hologram appears. 60 = most see-through, 100 = fully solid.',
  component: FeatureSliderInput,
};

export const holo_scanline: FeatureToggle = {
  name: 'Holosynth Scanline Flicker',
  description:
    'Renders a faint scanline flicker across your body (not visible until you spawn).',
  component: CheckboxInput,
};
