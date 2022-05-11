import { BabelFileResult } from '@babel/core';
import { Identifier, File as BabelFile } from '@babel/types';
export declare function buildWorkletString(
  fun: BabelFile,
  closureVariables: Array<Identifier>,
  name: string,
  inputMap: BabelFileResult['map']
): Array<string | null | undefined>;
