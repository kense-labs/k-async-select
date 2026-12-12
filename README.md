# k-async-select

K 语言的多通道等待库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

两个异步任务竞争，取消落败方，记录首个索引和值。支持一次消费或显式取消。

## 使用

```k
import async_select from "kense-labs/k-async-select@main";
```

[实际接口](async_select.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为两次提交所有 −1 至 2 的索引组合，检查落败方不能覆盖已交付结果。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
