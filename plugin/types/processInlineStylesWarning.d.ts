import { NodePath } from '@babel/core';
import { JSXAttribute } from '@babel/types';
import { ReanimatedPluginPass } from './types';
export declare function processInlineStylesWarning(
  path: NodePath<JSXAttribute>,
  state: ReanimatedPluginPass
): void;
