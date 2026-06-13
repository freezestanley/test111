export function mountPage({ container, runtime }) {
  container.innerHTML = `
    <section class="min-h-[70vh] flex items-center justify-center px-6 py-16">
      <div class="w-full max-w-2xl rounded-[32px] border border-slate-200 bg-white p-8 shadow-[0_24px_80px_rgba(15,23,42,0.08)] sm:p-12">
        <div class="space-y-6 text-center">
          <div class="inline-flex items-center justify-center rounded-full bg-slate-100 px-4 py-2 text-sm font-medium text-slate-600">
            WebGen Preview Gate Test
          </div>

          <div class="space-y-3">
            <h1 class="text-4xl font-semibold tracking-tight text-slate-900 sm:text-5xl">Hello World</h1>
            <p class="text-base leading-7 text-slate-600 sm:text-lg">
              这是一个最小测试项目，用来验证托管预览、状态脚本和交付前硬校验是否正常工作。
            </p>
          </div>

          <div class="grid gap-4 text-left sm:grid-cols-2">
            <div class="rounded-2xl bg-slate-50 p-5">
              <p class="text-sm text-slate-500">页面模式</p>
              <p class="mt-2 text-lg font-medium text-slate-900">${runtime.project.pageMode}</p>
            </div>
            <div class="rounded-2xl bg-slate-50 p-5">
              <p class="text-sm text-slate-500">适配目标</p>
              <p class="mt-2 text-lg font-medium text-slate-900">${runtime.preview.deviceTargets.join(" / ")}</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  `;

  runtime.refreshIcons();
}
