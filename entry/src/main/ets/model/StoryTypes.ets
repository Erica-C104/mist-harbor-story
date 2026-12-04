export enum EndingType { NONE, TRUTH, ACCOMPLICE, LOST }

export interface Choice {
  id: string;
  text: string;
  nextId: string;
  needItem?: string;
  minClue?: number;
  minTrust?: number;
  clue?: number;
  trust?: number;
  addItem?: string;
}

export interface StoryNode {
  id: string;
  title: string;
  text: string;
  choices: Choice[];
  ending?: EndingType;
}

export interface GameState {
  nodeId: string;
  clue: number;
  trust: number;
  items: string[];
  visited: string[];
  ending: EndingType;
}

export const FRESH_STATE: GameState = {
  nodeId: 'n0',
  clue: 0,
  trust: 0,
  items: [],
  visited: ['n0'],
  ending: EndingType.NONE
};
