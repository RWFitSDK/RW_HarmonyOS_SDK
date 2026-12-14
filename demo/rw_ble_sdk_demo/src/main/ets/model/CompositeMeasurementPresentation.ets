import { CompositeHealthItemBean } from 'rw_ble_sdk';

/** 仅展示当前完整上报包含的项目，不补占位值。 */
export class CompositeMeasurementPresentation {
  static format(items: CompositeHealthItemBean[]): string {
    const lines: string[] = []
    for (const item of items) {
      if (!Number.isFinite(item.value)) continue
      let text: string
      switch (item.dataType) {
        case 0x0503: text = `心率：${item.value} bpm`; break
        case 0x050A: text = `HRV：${item.value} ms`; break
        case 0x050D: text = `压力：${item.value}`; break
        case 0x0504: text = `血压：${item.value}/${item.extraValue} mmHg`; break
        case 0x0508: text = `体温：${item.value.toFixed(1)} ℃`; break
        case 0x0510: text = `血糖：${item.value.toFixed(1)} mmol/L`; break
        default: continue
      }
      lines.push(text)
    }
    return lines.join('\n')
  }
}
