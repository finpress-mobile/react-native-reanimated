import { NodePath } from '@babel/core';
import { ObjectMethod } from '@babel/types';
import { ReanimatedPluginPass } from './types';
export declare function processWorkletObjectMethod(
  path: NodePath<ObjectMethod>,
  state: ReanimatedPluginPass
): void;
