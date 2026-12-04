import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { GameState } from '../model/StoryTypes';

const STORE: string = 'story_store';
const KEY: string = 'save_v1';

export async function saveGame(ctx: common.UIAbilityContext, s: GameState): Promise<void> {
  const p = await preferences.getPreferences(ctx, STORE);
  await p.put(KEY, JSON.stringify(s));
  await p.flush();
}

export async function loadGame(ctx: common.UIAbilityContext): Promise<GameState | null> {
  const p = await preferences.getPreferences(ctx, STORE);
  const raw = await p.get(KEY, '');
  if (typeof raw !== 'string' || raw.length === 0) {
    return null;
  }
  try {
    return JSON.parse(raw) as GameState;
  } catch (e) {
    return null;
  }
}

export async function clearSave(ctx: common.UIAbilityContext): Promise<void> {
  const p = await preferences.getPreferences(ctx, STORE);
  await p.delete(KEY);
  await p.flush();
}

