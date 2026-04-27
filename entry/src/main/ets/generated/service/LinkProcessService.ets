import { LinkCompletionRules } from '../common/LinkCompletionRules';
import { LinkCleanupRules } from '../common/LinkCleanupRules';

interface ProcessResult {
  result: string;
  steps: string[];
}

interface BatchProcessResult {
  original: string;
  processed: string;
}

export class LinkProcessService {
  // 补全链接
  static completeLink(input: string): string {
    return LinkCompletionRules.completeLink(input);
  }

  // 清理链接
  static cleanLink(input: string): string {
    return LinkCleanupRules.cleanLink(input);
  }

  // 智能处理(先清理后补全)
  static smartProcess(input: string): ProcessResult {
    const steps: string[] = [];
    let result = input;

    // 第一步: 清理干扰字符
    const cleanResult = LinkCleanupRules.smartClean(result);
    if (cleanResult.removed.length > 0) {
      for (const item of cleanResult.removed) {
        steps.push(item);
      }
    }
    result = cleanResult.cleaned;

    // 第二步: 补全链接
    const completed = LinkCompletionRules.completeLink(result);
    if (completed !== result) {
      steps.push('已补全链接前缀');
    }
    result = completed;

    return {
      result: result,
      steps: steps
    };
  }

  // 批量处理
  static batchProcess(inputs: string[]): BatchProcessResult[] {
    const results: BatchProcessResult[] = [];
    for (let i = 0; i < inputs.length; i++) {
      results.push({
        original: inputs[i],
        processed: LinkProcessService.smartProcess(inputs[i]).result
      });
    }
    return results;
  }
}