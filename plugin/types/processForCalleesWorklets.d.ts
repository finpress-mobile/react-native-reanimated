import { NodePath } from '@babel/core';
import { CallExpression } from '@babel/types';
import { ReanimatedPluginPass } from './types';
export declare function processForCalleesWorklets(
  path: NodePath<CallExpression>,
  state: ReanimatedPluginPass
): void;
