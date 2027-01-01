import { BlockQuote, Section, Stack } from 'tgui-core/components';

import { Window } from '../layouts';

const tipstyle = {
  color: 'white',
};

const noticestyle = {
  color: 'lightblue',
};

export const AntagInfoWireCorrupted = (props) => {
  return (
    <Window width={660} height={660}>
      <Window.Content backgroundColor="#0d0d0d">
        <Stack fill>
          <Stack.Item>
            <Section fill>
              <Stack vertical fill>
                <Stack.Item fontSize="25px">
                  You are the Wire Corrupted
                </Stack.Item>
                <Stack.Item>
                  <BlockQuote>
                    You are part of the fleshmind, this means any fleshmind
                    entities, structures, mobs are your ally. You must not
                    attack them. You must roleplay that you are part of the
                    fleshmind. Your number one goal is converting other hosts
                    and spreading the flesh.
                  </BlockQuote>
                </Stack.Item>
                <Stack.Divider />
                <Stack.Item textColor="label">
                  Assist your wirepriest in spreading the
                  <s>corruption</s> loving embrace of the wireweed.
                </Stack.Item>
              </Stack>
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};
