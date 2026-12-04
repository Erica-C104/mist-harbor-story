import { Choice, GameState, StoryNode, EndingType } from './StoryTypes';

export class GameEngine {
  private state: GameState;
  private nodes: StoryNode[];

  constructor(nodes: StoryNode[]) {
    this.nodes = nodes;
    this.state = this.freshState();
  }

  freshState(): GameState {
    return { nodeId: 'n0', clue: 0, trust: 0, items: [], visited: ['n0'], ending: EndingType.NONE };
  }

  /** 返回副本，页面拿到新对象才能触发 UI 刷新 */
  getState(): GameState {
    return {
      nodeId: this.state.nodeId, clue: this.state.clue, trust: this.state.trust,
      items: [...this.state.items], visited: [...this.state.visited], ending: this.state.ending
    };
  }

  getNode(id?: string): StoryNode {
    const target = id ?? this.state.nodeId;
    const n = this.nodes.find(item => item.id === target);
    if (!n) { throw new Error(`节点不存在: ${target}`); }
    return n;
  }

  /** 条件判断：道具 + 属性门槛 */
  canChoose(c: Choice): boolean {
    if (c.needItem && !this.state.items.includes(c.needItem)) return false;
    if (c.minClue !== undefined && this.state.clue < c.minClue) return false;
    return true;
  }

  /** 执行一次选择：改属性 → 记道具 → 跳节点 → 判结局 */
  choose(c: Choice): GameState {
    if (!this.canChoose(c)) throw new Error('条件不满足，该选项不可用');
    this.state.clue += c.clue ?? 0;
    this.state.trust += c.trust ?? 0;
    if (c.addItem && !this.state.items.includes(c.addItem)) this.state.items.push(c.addItem);
    this.state.nodeId = c.nextId;
    if (!this.state.visited.includes(c.nextId)) this.state.visited.push(c.nextId);
    const next = this.getNode();
    this.state.ending = next.ending ?? EndingType.NONE;
    return this.getState();
  }

  load(state: GameState): GameState { this.state = state; return this.getState(); }
}
