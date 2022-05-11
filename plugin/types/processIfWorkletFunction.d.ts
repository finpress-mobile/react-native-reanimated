import { NodePath, Node } from '@babel/core';
import { ReanimatedPluginPass } from './types';
export declare function processIfWorkletFunction(
  path: NodePath<Node>,
  state: ReanimatedPluginPass
): void;
