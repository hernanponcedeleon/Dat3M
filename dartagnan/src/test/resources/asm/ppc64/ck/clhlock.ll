; ModuleID = 'benchmarks/ck/clhlock.c'
source_filename = "benchmarks/ck/clhlock.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_spinlock_clh = type { i32, ptr }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !25
@nodes = dso_local global ptr null, align 8, !dbg !47
@lock = dso_local global ptr null, align 8, !dbg !45
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !28
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/clhlock.c\00", align 1, !dbg !34
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !39

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !57 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !61, !DIExpression(), !62)
    #dbg_declare(ptr %3, !63, !DIExpression(), !64)
  %5 = load ptr, ptr %2, align 8, !dbg !65
  %6 = ptrtoint ptr %5 to i64, !dbg !66
  store i64 %6, ptr %3, align 8, !dbg !64
    #dbg_declare(ptr %4, !67, !DIExpression(), !68)
  %7 = load ptr, ptr @nodes, align 8, !dbg !69
  %8 = load i64, ptr %3, align 8, !dbg !70
  %9 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i64 %8, !dbg !69
  store ptr %9, ptr %4, align 8, !dbg !68
  %10 = load ptr, ptr %4, align 8, !dbg !71
  call void @ck_spinlock_clh_lock(ptr noundef @lock, ptr noundef %10), !dbg !72
  %11 = load i32, ptr @x, align 4, !dbg !73
  %12 = add nsw i32 %11, 1, !dbg !73
  store i32 %12, ptr @x, align 4, !dbg !73
  %13 = load i32, ptr @y, align 4, !dbg !74
  %14 = add nsw i32 %13, 1, !dbg !74
  store i32 %14, ptr @y, align 4, !dbg !74
  call void @ck_spinlock_clh_unlock(ptr noundef %4), !dbg !75
  ret ptr null, !dbg !76
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !77 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !81, !DIExpression(), !82)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !83, !DIExpression(), !84)
    #dbg_declare(ptr %5, !85, !DIExpression(), !86)
  %6 = load ptr, ptr %4, align 8, !dbg !87
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 0, !dbg !88
  store i32 1, ptr %7, align 8, !dbg !89
  call void @ck_pr_fence_store_atomic(), !dbg !90
  %8 = load ptr, ptr %3, align 8, !dbg !91
  %9 = load ptr, ptr %4, align 8, !dbg !92
  %10 = call ptr @ck_pr_fas_ptr(ptr noundef %8, ptr noundef %9), !dbg !93
  store ptr %10, ptr %5, align 8, !dbg !94
  %11 = load ptr, ptr %5, align 8, !dbg !95
  %12 = load ptr, ptr %4, align 8, !dbg !96
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %12, i32 0, i32 1, !dbg !97
  store ptr %11, ptr %13, align 8, !dbg !98
  call void @ck_pr_fence_load(), !dbg !99
  br label %14, !dbg !100

14:                                               ; preds = %19, %2
  %15 = load ptr, ptr %5, align 8, !dbg !101
  %16 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %15, i32 0, i32 0, !dbg !101
  %17 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %16), !dbg !101
  %18 = icmp eq i32 %17, 1, !dbg !102
  br i1 %18, label %19, label %20, !dbg !100

19:                                               ; preds = %14
  call void @ck_pr_stall(), !dbg !103
  br label %14, !dbg !100, !llvm.loop !104

20:                                               ; preds = %14
  call void @ck_pr_fence_lock(), !dbg !107
  ret void, !dbg !108
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_unlock(ptr noundef %0) #0 !dbg !109 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !112, !DIExpression(), !113)
    #dbg_declare(ptr %3, !114, !DIExpression(), !115)
  %4 = load ptr, ptr %2, align 8, !dbg !116
  %5 = getelementptr inbounds ptr, ptr %4, i64 0, !dbg !116
  %6 = load ptr, ptr %5, align 8, !dbg !116
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 1, !dbg !117
  %8 = load ptr, ptr %7, align 8, !dbg !117
  store ptr %8, ptr %3, align 8, !dbg !118
  call void @ck_pr_fence_unlock(), !dbg !119
  %9 = load ptr, ptr %2, align 8, !dbg !120
  %10 = load ptr, ptr %9, align 8, !dbg !120
  %11 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %10, i32 0, i32 0, !dbg !120
  call void @ck_pr_md_store_uint(ptr noundef %11, i32 noundef zeroext 0), !dbg !120
  %12 = load ptr, ptr %3, align 8, !dbg !121
  %13 = load ptr, ptr %2, align 8, !dbg !122
  store ptr %12, ptr %13, align 8, !dbg !123
  ret void, !dbg !124
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !125 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.ck_spinlock_clh, align 8
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !128, !DIExpression(), !134)
    #dbg_declare(ptr %3, !135, !DIExpression(), !136)
    #dbg_declare(ptr %4, !137, !DIExpression(), !138)
  call void @ck_spinlock_clh_init(ptr noundef @lock, ptr noundef %4), !dbg !139
  %6 = call noalias ptr @malloc(i64 noundef 48) #6, !dbg !140
  store ptr %6, ptr @nodes, align 8, !dbg !141
  store i32 0, ptr %3, align 4, !dbg !142
  br label %7, !dbg !144

7:                                                ; preds = %15, %0
  %8 = load i32, ptr %3, align 4, !dbg !145
  %9 = icmp slt i32 %8, 3, !dbg !147
  br i1 %9, label %10, label %18, !dbg !148

10:                                               ; preds = %7
    #dbg_declare(ptr %5, !149, !DIExpression(), !151)
  %11 = load ptr, ptr @nodes, align 8, !dbg !152
  %12 = load i32, ptr %3, align 4, !dbg !153
  %13 = sext i32 %12 to i64, !dbg !152
  %14 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %11, i64 %13, !dbg !152
  call void @ck_spinlock_clh_init(ptr noundef %5, ptr noundef %14), !dbg !154
  br label %15, !dbg !155

15:                                               ; preds = %10
  %16 = load i32, ptr %3, align 4, !dbg !156
  %17 = add nsw i32 %16, 1, !dbg !156
  store i32 %17, ptr %3, align 4, !dbg !156
  br label %7, !dbg !157, !llvm.loop !158

18:                                               ; preds = %7
  store i32 0, ptr %3, align 4, !dbg !160
  br label %19, !dbg !162

19:                                               ; preds = %33, %18
  %20 = load i32, ptr %3, align 4, !dbg !163
  %21 = icmp slt i32 %20, 3, !dbg !165
  br i1 %21, label %22, label %36, !dbg !166

22:                                               ; preds = %19
  %23 = load i32, ptr %3, align 4, !dbg !167
  %24 = sext i32 %23 to i64, !dbg !170
  %25 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %24, !dbg !170
  %26 = load i32, ptr %3, align 4, !dbg !171
  %27 = sext i32 %26 to i64, !dbg !172
  %28 = inttoptr i64 %27 to ptr, !dbg !173
  %29 = call signext i32 @pthread_create(ptr noundef %25, ptr noundef null, ptr noundef @run, ptr noundef %28) #7, !dbg !174
  %30 = icmp ne i32 %29, 0, !dbg !175
  br i1 %30, label %31, label %32, !dbg !176

31:                                               ; preds = %22
  call void @exit(i32 noundef signext 1) #8, !dbg !177
  unreachable, !dbg !177

32:                                               ; preds = %22
  br label %33, !dbg !179

33:                                               ; preds = %32
  %34 = load i32, ptr %3, align 4, !dbg !180
  %35 = add nsw i32 %34, 1, !dbg !180
  store i32 %35, ptr %3, align 4, !dbg !180
  br label %19, !dbg !181, !llvm.loop !182

36:                                               ; preds = %19
  store i32 0, ptr %3, align 4, !dbg !184
  br label %37, !dbg !186

37:                                               ; preds = %49, %36
  %38 = load i32, ptr %3, align 4, !dbg !187
  %39 = icmp slt i32 %38, 3, !dbg !189
  br i1 %39, label %40, label %52, !dbg !190

40:                                               ; preds = %37
  %41 = load i32, ptr %3, align 4, !dbg !191
  %42 = sext i32 %41 to i64, !dbg !194
  %43 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %42, !dbg !194
  %44 = load i64, ptr %43, align 8, !dbg !194
  %45 = call signext i32 @pthread_join(i64 noundef %44, ptr noundef null), !dbg !195
  %46 = icmp ne i32 %45, 0, !dbg !196
  br i1 %46, label %47, label %48, !dbg !197

47:                                               ; preds = %40
  call void @exit(i32 noundef signext 1) #8, !dbg !198
  unreachable, !dbg !198

48:                                               ; preds = %40
  br label %49, !dbg !200

49:                                               ; preds = %48
  %50 = load i32, ptr %3, align 4, !dbg !201
  %51 = add nsw i32 %50, 1, !dbg !201
  store i32 %51, ptr %3, align 4, !dbg !201
  br label %37, !dbg !202, !llvm.loop !203

52:                                               ; preds = %37
  %53 = load i32, ptr @x, align 4, !dbg !205
  %54 = icmp eq i32 %53, 3, !dbg !205
  br i1 %54, label %55, label %59, !dbg !205

55:                                               ; preds = %52
  %56 = load i32, ptr @y, align 4, !dbg !205
  %57 = icmp eq i32 %56, 3, !dbg !205
  br i1 %57, label %58, label %59, !dbg !208

58:                                               ; preds = %55
  br label %60, !dbg !208

59:                                               ; preds = %55, %52
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 61, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !205
  unreachable, !dbg !205

60:                                               ; preds = %58
  %61 = load ptr, ptr @nodes, align 8, !dbg !209
  call void @free(ptr noundef %61) #7, !dbg !210
  ret i32 0, !dbg !211
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_init(ptr noundef %0, ptr noundef %1) #0 !dbg !212 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !213, !DIExpression(), !214)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !215, !DIExpression(), !216)
  %5 = load ptr, ptr %4, align 8, !dbg !217
  %6 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %5, i32 0, i32 1, !dbg !218
  store ptr null, ptr %6, align 8, !dbg !219
  %7 = load ptr, ptr %4, align 8, !dbg !220
  %8 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 0, i32 0, !dbg !221
  store i32 0, ptr %8, align 8, !dbg !222
  %9 = load ptr, ptr %4, align 8, !dbg !223
  %10 = load ptr, ptr %3, align 8, !dbg !224
  store ptr %9, ptr %10, align 8, !dbg !225
  call void @ck_pr_barrier(), !dbg !226
  ret void, !dbg !227
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store_atomic() #0 !dbg !228 {
  call void @ck_pr_fence_strict_store_atomic(), !dbg !232
  ret void, !dbg !232
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !233 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !237, !DIExpression(), !238)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !239, !DIExpression(), !238)
    #dbg_declare(ptr %5, !240, !DIExpression(), !238)
  %6 = load ptr, ptr %3, align 8, !dbg !238
  %7 = load ptr, ptr %4, align 8, !dbg !238
  %8 = call ptr asm sideeffect "1:lwarx $0, 0, $1;stwcx. $2, 0, $1;bne- 1b;", "=&r,r,r,~{memory},~{cc}"(ptr %6, ptr %7) #7, !dbg !238, !srcloc !241
  store ptr %8, ptr %5, align 8, !dbg !238
  %9 = load ptr, ptr %5, align 8, !dbg !238
  ret ptr %9, !dbg !238
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !242 {
  call void @ck_pr_fence_strict_load(), !dbg !243
  ret void, !dbg !243
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !244 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !247, !DIExpression(), !248)
    #dbg_declare(ptr %3, !249, !DIExpression(), !248)
  %4 = load ptr, ptr %2, align 8, !dbg !248
  %5 = call i32 asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #7, !dbg !248, !srcloc !250
  store i32 %5, ptr %3, align 4, !dbg !248
  %6 = load i32, ptr %3, align 4, !dbg !248
  ret i32 %6, !dbg !248
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !251 {
  call void asm sideeffect "or 1, 1, 1;or 2, 2, 2;", "~{memory}"() #7, !dbg !252, !srcloc !253
  ret void, !dbg !254
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !255 {
  call void @ck_pr_fence_strict_lock(), !dbg !256
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store_atomic() #0 !dbg !257 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !258, !srcloc !259
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !260 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !261, !srcloc !262
  ret void, !dbg !261
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !263 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !264, !srcloc !265
  ret void, !dbg !264
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !266 {
  call void @ck_pr_fence_strict_unlock(), !dbg !267
  ret void, !dbg !267
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !268 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !271, !DIExpression(), !272)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !273, !DIExpression(), !272)
  %5 = load ptr, ptr %3, align 8, !dbg !272
  %6 = load i32, ptr %4, align 4, !dbg !272
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, i32 %6) #7, !dbg !272, !srcloc !274
  ret void, !dbg !272
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !275 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !276, !srcloc !277
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !278 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !280, !srcloc !281
  ret void, !dbg !282
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!49, !50, !51, !52, !53, !54, !55}
!llvm.ident = !{!56}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !27, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/clhlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "0af09b1974609271dca9b2d2cb44f584")
!4 = !{!5, !8, !9, !18, !21, !23}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 76, baseType: !7)
!6 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_clh_t", file: !11, line: 43, baseType: !12)
!11 = !DIFile(filename: "ck/include/spinlock/clh.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "322aa46b9b9d14e37fa2ad3ef8618ff8")
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_clh", file: !11, line: 39, size: 128, elements: !13)
!13 = !{!14, !16}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !12, file: !11, line: 40, baseType: !15, size: 32)
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "previous", scope: !12, file: !11, line: 41, baseType: !17, size: 64, offset: 64)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !19, line: 18, baseType: !20)
!19 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!20 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!24 = !{!0, !25, !28, !34, !39, !45, !47}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !27, isLocal: false, isDefinition: true)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 248, elements: !32)
!31 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 31)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 192, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 24)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 88, elements: !43)
!42 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !31)
!43 = !{!44}
!44 = !DISubrange(count: 11)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 11, type: !9, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 12, type: !9, isLocal: false, isDefinition: true)
!49 = !{i32 7, !"Dwarf Version", i32 5}
!50 = !{i32 2, !"Debug Info Version", i32 3}
!51 = !{i32 1, !"wchar_size", i32 4}
!52 = !{i32 8, !"PIC Level", i32 2}
!53 = !{i32 7, !"PIE Level", i32 2}
!54 = !{i32 7, !"uwtable", i32 2}
!55 = !{i32 7, !"frame-pointer", i32 2}
!56 = !{!"Debian clang version 19.1.7 (3+b1)"}
!57 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !58, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !60)
!58 = !DISubroutineType(types: !59)
!59 = !{!8, !8}
!60 = !{}
!61 = !DILocalVariable(name: "arg", arg: 1, scope: !57, file: !3, line: 14, type: !8)
!62 = !DILocation(line: 14, column: 17, scope: !57)
!63 = !DILocalVariable(name: "tid", scope: !57, file: !3, line: 16, type: !5)
!64 = !DILocation(line: 16, column: 14, scope: !57)
!65 = !DILocation(line: 16, column: 32, scope: !57)
!66 = !DILocation(line: 16, column: 21, scope: !57)
!67 = !DILocalVariable(name: "thread_node", scope: !57, file: !3, line: 18, type: !9)
!68 = !DILocation(line: 18, column: 24, scope: !57)
!69 = !DILocation(line: 18, column: 39, scope: !57)
!70 = !DILocation(line: 18, column: 45, scope: !57)
!71 = !DILocation(line: 20, column: 33, scope: !57)
!72 = !DILocation(line: 20, column: 5, scope: !57)
!73 = !DILocation(line: 22, column: 6, scope: !57)
!74 = !DILocation(line: 23, column: 6, scope: !57)
!75 = !DILocation(line: 25, column: 5, scope: !57)
!76 = !DILocation(line: 27, column: 5, scope: !57)
!77 = distinct !DISubprogram(name: "ck_spinlock_clh_lock", scope: !11, file: !11, line: 69, type: !78, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!78 = !DISubroutineType(types: !79)
!79 = !{null, !80, !17}
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!81 = !DILocalVariable(name: "queue", arg: 1, scope: !77, file: !11, line: 69, type: !80)
!82 = !DILocation(line: 69, column: 47, scope: !77)
!83 = !DILocalVariable(name: "thread", arg: 2, scope: !77, file: !11, line: 69, type: !17)
!84 = !DILocation(line: 69, column: 78, scope: !77)
!85 = !DILocalVariable(name: "previous", scope: !77, file: !11, line: 71, type: !17)
!86 = !DILocation(line: 71, column: 26, scope: !77)
!87 = !DILocation(line: 74, column: 2, scope: !77)
!88 = !DILocation(line: 74, column: 10, scope: !77)
!89 = !DILocation(line: 74, column: 15, scope: !77)
!90 = !DILocation(line: 75, column: 2, scope: !77)
!91 = !DILocation(line: 81, column: 27, scope: !77)
!92 = !DILocation(line: 81, column: 34, scope: !77)
!93 = !DILocation(line: 81, column: 13, scope: !77)
!94 = !DILocation(line: 81, column: 11, scope: !77)
!95 = !DILocation(line: 82, column: 21, scope: !77)
!96 = !DILocation(line: 82, column: 2, scope: !77)
!97 = !DILocation(line: 82, column: 10, scope: !77)
!98 = !DILocation(line: 82, column: 19, scope: !77)
!99 = !DILocation(line: 85, column: 2, scope: !77)
!100 = !DILocation(line: 86, column: 2, scope: !77)
!101 = !DILocation(line: 86, column: 9, scope: !77)
!102 = !DILocation(line: 86, column: 42, scope: !77)
!103 = !DILocation(line: 87, column: 3, scope: !77)
!104 = distinct !{!104, !100, !105, !106}
!105 = !DILocation(line: 87, column: 15, scope: !77)
!106 = !{!"llvm.loop.mustprogress"}
!107 = !DILocation(line: 89, column: 2, scope: !77)
!108 = !DILocation(line: 90, column: 2, scope: !77)
!109 = distinct !DISubprogram(name: "ck_spinlock_clh_unlock", scope: !11, file: !11, line: 94, type: !110, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!110 = !DISubroutineType(types: !111)
!111 = !{null, !80}
!112 = !DILocalVariable(name: "thread", arg: 1, scope: !109, file: !11, line: 94, type: !80)
!113 = !DILocation(line: 94, column: 49, scope: !109)
!114 = !DILocalVariable(name: "previous", scope: !109, file: !11, line: 96, type: !17)
!115 = !DILocation(line: 96, column: 26, scope: !109)
!116 = !DILocation(line: 105, column: 13, scope: !109)
!117 = !DILocation(line: 105, column: 24, scope: !109)
!118 = !DILocation(line: 105, column: 11, scope: !109)
!119 = !DILocation(line: 110, column: 2, scope: !109)
!120 = !DILocation(line: 111, column: 2, scope: !109)
!121 = !DILocation(line: 118, column: 12, scope: !109)
!122 = !DILocation(line: 118, column: 3, scope: !109)
!123 = !DILocation(line: 118, column: 10, scope: !109)
!124 = !DILocation(line: 119, column: 2, scope: !109)
!125 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 30, type: !126, scopeLine: 31, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !60)
!126 = !DISubroutineType(types: !127)
!127 = !{!27}
!128 = !DILocalVariable(name: "threads", scope: !125, file: !3, line: 32, type: !129)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 192, elements: !132)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !131, line: 27, baseType: !20)
!131 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!132 = !{!133}
!133 = !DISubrange(count: 3)
!134 = !DILocation(line: 32, column: 15, scope: !125)
!135 = !DILocalVariable(name: "i", scope: !125, file: !3, line: 33, type: !27)
!136 = !DILocation(line: 33, column: 9, scope: !125)
!137 = !DILocalVariable(name: "unowned", scope: !125, file: !3, line: 35, type: !10)
!138 = !DILocation(line: 35, column: 23, scope: !125)
!139 = !DILocation(line: 36, column: 5, scope: !125)
!140 = !DILocation(line: 38, column: 34, scope: !125)
!141 = !DILocation(line: 38, column: 11, scope: !125)
!142 = !DILocation(line: 39, column: 12, scope: !143)
!143 = distinct !DILexicalBlock(scope: !125, file: !3, line: 39, column: 5)
!144 = !DILocation(line: 39, column: 10, scope: !143)
!145 = !DILocation(line: 39, column: 17, scope: !146)
!146 = distinct !DILexicalBlock(scope: !143, file: !3, line: 39, column: 5)
!147 = !DILocation(line: 39, column: 19, scope: !146)
!148 = !DILocation(line: 39, column: 5, scope: !143)
!149 = !DILocalVariable(name: "ptr", scope: !150, file: !3, line: 41, type: !9)
!150 = distinct !DILexicalBlock(scope: !146, file: !3, line: 40, column: 5)
!151 = !DILocation(line: 41, column: 28, scope: !150)
!152 = !DILocation(line: 42, column: 37, scope: !150)
!153 = !DILocation(line: 42, column: 43, scope: !150)
!154 = !DILocation(line: 42, column: 9, scope: !150)
!155 = !DILocation(line: 43, column: 5, scope: !150)
!156 = !DILocation(line: 39, column: 32, scope: !146)
!157 = !DILocation(line: 39, column: 5, scope: !146)
!158 = distinct !{!158, !148, !159, !106}
!159 = !DILocation(line: 43, column: 5, scope: !143)
!160 = !DILocation(line: 45, column: 12, scope: !161)
!161 = distinct !DILexicalBlock(scope: !125, file: !3, line: 45, column: 5)
!162 = !DILocation(line: 45, column: 10, scope: !161)
!163 = !DILocation(line: 45, column: 17, scope: !164)
!164 = distinct !DILexicalBlock(scope: !161, file: !3, line: 45, column: 5)
!165 = !DILocation(line: 45, column: 19, scope: !164)
!166 = !DILocation(line: 45, column: 5, scope: !161)
!167 = !DILocation(line: 47, column: 37, scope: !168)
!168 = distinct !DILexicalBlock(scope: !169, file: !3, line: 47, column: 13)
!169 = distinct !DILexicalBlock(scope: !164, file: !3, line: 46, column: 5)
!170 = !DILocation(line: 47, column: 29, scope: !168)
!171 = !DILocation(line: 47, column: 69, scope: !168)
!172 = !DILocation(line: 47, column: 60, scope: !168)
!173 = !DILocation(line: 47, column: 52, scope: !168)
!174 = !DILocation(line: 47, column: 13, scope: !168)
!175 = !DILocation(line: 47, column: 72, scope: !168)
!176 = !DILocation(line: 47, column: 13, scope: !169)
!177 = !DILocation(line: 49, column: 13, scope: !178)
!178 = distinct !DILexicalBlock(scope: !168, file: !3, line: 48, column: 9)
!179 = !DILocation(line: 51, column: 5, scope: !169)
!180 = !DILocation(line: 45, column: 32, scope: !164)
!181 = !DILocation(line: 45, column: 5, scope: !164)
!182 = distinct !{!182, !166, !183, !106}
!183 = !DILocation(line: 51, column: 5, scope: !161)
!184 = !DILocation(line: 53, column: 12, scope: !185)
!185 = distinct !DILexicalBlock(scope: !125, file: !3, line: 53, column: 5)
!186 = !DILocation(line: 53, column: 10, scope: !185)
!187 = !DILocation(line: 53, column: 17, scope: !188)
!188 = distinct !DILexicalBlock(scope: !185, file: !3, line: 53, column: 5)
!189 = !DILocation(line: 53, column: 19, scope: !188)
!190 = !DILocation(line: 53, column: 5, scope: !185)
!191 = !DILocation(line: 55, column: 34, scope: !192)
!192 = distinct !DILexicalBlock(scope: !193, file: !3, line: 55, column: 13)
!193 = distinct !DILexicalBlock(scope: !188, file: !3, line: 54, column: 5)
!194 = !DILocation(line: 55, column: 26, scope: !192)
!195 = !DILocation(line: 55, column: 13, scope: !192)
!196 = !DILocation(line: 55, column: 44, scope: !192)
!197 = !DILocation(line: 55, column: 13, scope: !193)
!198 = !DILocation(line: 57, column: 13, scope: !199)
!199 = distinct !DILexicalBlock(scope: !192, file: !3, line: 56, column: 9)
!200 = !DILocation(line: 59, column: 5, scope: !193)
!201 = !DILocation(line: 53, column: 32, scope: !188)
!202 = !DILocation(line: 53, column: 5, scope: !188)
!203 = distinct !{!203, !190, !204, !106}
!204 = !DILocation(line: 59, column: 5, scope: !185)
!205 = !DILocation(line: 61, column: 5, scope: !206)
!206 = distinct !DILexicalBlock(scope: !207, file: !3, line: 61, column: 5)
!207 = distinct !DILexicalBlock(scope: !125, file: !3, line: 61, column: 5)
!208 = !DILocation(line: 61, column: 5, scope: !207)
!209 = !DILocation(line: 63, column: 10, scope: !125)
!210 = !DILocation(line: 63, column: 5, scope: !125)
!211 = !DILocation(line: 65, column: 5, scope: !125)
!212 = distinct !DISubprogram(name: "ck_spinlock_clh_init", scope: !11, file: !11, line: 46, type: !78, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!213 = !DILocalVariable(name: "lock", arg: 1, scope: !212, file: !11, line: 46, type: !80)
!214 = !DILocation(line: 46, column: 47, scope: !212)
!215 = !DILocalVariable(name: "unowned", arg: 2, scope: !212, file: !11, line: 46, type: !17)
!216 = !DILocation(line: 46, column: 77, scope: !212)
!217 = !DILocation(line: 49, column: 2, scope: !212)
!218 = !DILocation(line: 49, column: 11, scope: !212)
!219 = !DILocation(line: 49, column: 20, scope: !212)
!220 = !DILocation(line: 50, column: 2, scope: !212)
!221 = !DILocation(line: 50, column: 11, scope: !212)
!222 = !DILocation(line: 50, column: 16, scope: !212)
!223 = !DILocation(line: 51, column: 10, scope: !212)
!224 = !DILocation(line: 51, column: 3, scope: !212)
!225 = !DILocation(line: 51, column: 8, scope: !212)
!226 = !DILocation(line: 52, column: 2, scope: !212)
!227 = !DILocation(line: 53, column: 2, scope: !212)
!228 = distinct !DISubprogram(name: "ck_pr_fence_store_atomic", scope: !229, file: !229, line: 112, type: !230, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!229 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!230 = !DISubroutineType(types: !231)
!231 = !{null}
!232 = !DILocation(line: 112, column: 1, scope: !228)
!233 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !234, file: !234, line: 214, type: !235, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!234 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!235 = !DISubroutineType(types: !236)
!236 = !{!8, !8, !8}
!237 = !DILocalVariable(name: "target", arg: 1, scope: !233, file: !234, line: 214, type: !8)
!238 = !DILocation(line: 214, column: 1, scope: !233)
!239 = !DILocalVariable(name: "v", arg: 2, scope: !233, file: !234, line: 214, type: !8)
!240 = !DILocalVariable(name: "previous", scope: !233, file: !234, line: 214, type: !8)
!241 = !{i64 2147733104}
!242 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !229, file: !229, line: 116, type: !230, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!243 = !DILocation(line: 116, column: 1, scope: !242)
!244 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !234, file: !234, line: 115, type: !245, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!245 = !DISubroutineType(types: !246)
!246 = !{!15, !21}
!247 = !DILocalVariable(name: "target", arg: 1, scope: !244, file: !234, line: 115, type: !21)
!248 = !DILocation(line: 115, column: 1, scope: !244)
!249 = !DILocalVariable(name: "r", scope: !244, file: !234, line: 115, type: !15)
!250 = !{i64 2147723451}
!251 = distinct !DISubprogram(name: "ck_pr_stall", scope: !234, file: !234, line: 55, type: !230, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!252 = !DILocation(line: 58, column: 2, scope: !251)
!253 = !{i64 225679}
!254 = !DILocation(line: 60, column: 2, scope: !251)
!255 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !229, file: !229, line: 122, type: !230, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!256 = !DILocation(line: 122, column: 1, scope: !255)
!257 = distinct !DISubprogram(name: "ck_pr_fence_strict_store_atomic", scope: !234, file: !234, line: 79, type: !230, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!258 = !DILocation(line: 79, column: 1, scope: !257)
!259 = !{i64 2147719224}
!260 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !234, file: !234, line: 83, type: !230, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!261 = !DILocation(line: 83, column: 1, scope: !260)
!262 = !{i64 2147720053}
!263 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !234, file: !234, line: 89, type: !230, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!264 = !DILocation(line: 89, column: 1, scope: !263)
!265 = !{i64 2147721278}
!266 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !229, file: !229, line: 123, type: !230, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!267 = !DILocation(line: 123, column: 1, scope: !266)
!268 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !234, file: !234, line: 141, type: !269, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !60)
!269 = !DISubroutineType(types: !270)
!270 = !{null, !23, !15}
!271 = !DILocalVariable(name: "target", arg: 1, scope: !268, file: !234, line: 141, type: !23)
!272 = !DILocation(line: 141, column: 1, scope: !268)
!273 = !DILocalVariable(name: "v", arg: 2, scope: !268, file: !234, line: 141, type: !15)
!274 = !{i64 2147726391}
!275 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !234, file: !234, line: 90, type: !230, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!276 = !DILocation(line: 90, column: 1, scope: !275)
!277 = !{i64 2147721480}
!278 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !279, file: !279, line: 37, type: !230, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!279 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!280 = !DILocation(line: 40, column: 2, scope: !278)
!281 = !{i64 272138}
!282 = !DILocation(line: 41, column: 2, scope: !278)
