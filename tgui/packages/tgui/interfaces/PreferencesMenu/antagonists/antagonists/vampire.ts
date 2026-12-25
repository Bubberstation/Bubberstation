import { type Antagonist, Category } from '../base';

const Vampire: Antagonist = {
  key: 'vampire',
  name: 'Vampire',
  description: [
    `
      Embraced into undeath and driven by an endless thirst for blood.
      Keep the Masquerade, feed from the shadows, and bend the crew to your will.
    `,
  ],
  category: Category.Roundstart,
  priority: -1,
};

export default Vampire;
