; ModuleID = 'benchmarks/ck/clhlock.c'
source_filename = "benchmarks/ck/clhlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_clh = type { i32, ptr }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !23
@nodes = dso_local global ptr null, align 8, !dbg !45
@lock = dso_local global ptr null, align 8, !dbg !43
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !26
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/clhlock.c\00", align 1, !dbg !32
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !37

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !55 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !59, !DIExpression(), !60)
    #dbg_declare(ptr %3, !61, !DIExpression(), !62)
  %5 = load ptr, ptr %2, align 8, !dbg !63
  %6 = ptrtoint ptr %5 to i64, !dbg !64
  store i64 %6, ptr %3, align 8, !dbg !62
    #dbg_declare(ptr %4, !65, !DIExpression(), !66)
  %7 = load ptr, ptr @nodes, align 8, !dbg !67
  %8 = load i64, ptr %3, align 8, !dbg !68
  %9 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i64 %8, !dbg !67
  store ptr %9, ptr %4, align 8, !dbg !66
  %10 = load ptr, ptr %4, align 8, !dbg !69
  call void @ck_spinlock_clh_lock(ptr noundef @lock, ptr noundef %10), !dbg !70
  %11 = load i32, ptr @x, align 4, !dbg !71
  %12 = add nsw i32 %11, 1, !dbg !71
  store i32 %12, ptr @x, align 4, !dbg !71
  %13 = load i32, ptr @y, align 4, !dbg !72
  %14 = add nsw i32 %13, 1, !dbg !72
  store i32 %14, ptr @y, align 4, !dbg !72
  call void @ck_spinlock_clh_unlock(ptr noundef %4), !dbg !73
  ret ptr null, !dbg !74
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !75 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !79, !DIExpression(), !80)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !81, !DIExpression(), !82)
    #dbg_declare(ptr %5, !83, !DIExpression(), !84)
  %6 = load ptr, ptr %4, align 8, !dbg !85
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 0, !dbg !86
  store i32 1, ptr %7, align 8, !dbg !87
  call void @ck_pr_fence_store_atomic(), !dbg !88
  %8 = load ptr, ptr %3, align 8, !dbg !89
  %9 = load ptr, ptr %4, align 8, !dbg !90
  %10 = call ptr @ck_pr_fas_ptr(ptr noundef %8, ptr noundef %9), !dbg !91
  store ptr %10, ptr %5, align 8, !dbg !92
  %11 = load ptr, ptr %5, align 8, !dbg !93
  %12 = load ptr, ptr %4, align 8, !dbg !94
  %13 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %12, i32 0, i32 1, !dbg !95
  store ptr %11, ptr %13, align 8, !dbg !96
  call void @ck_pr_fence_load(), !dbg !97
  br label %14, !dbg !98

14:                                               ; preds = %19, %2
  %15 = load ptr, ptr %5, align 8, !dbg !99
  %16 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %15, i32 0, i32 0, !dbg !99
  %17 = call i32 @ck_pr_md_load_uint(ptr noundef %16), !dbg !99
  %18 = icmp eq i32 %17, 1, !dbg !100
  br i1 %18, label %19, label %20, !dbg !98

19:                                               ; preds = %14
  call void @ck_pr_stall(), !dbg !101
  br label %14, !dbg !98, !llvm.loop !102

20:                                               ; preds = %14
  call void @ck_pr_fence_lock(), !dbg !105
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_unlock(ptr noundef %0) #0 !dbg !107 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !110, !DIExpression(), !111)
    #dbg_declare(ptr %3, !112, !DIExpression(), !113)
  %4 = load ptr, ptr %2, align 8, !dbg !114
  %5 = getelementptr inbounds ptr, ptr %4, i64 0, !dbg !114
  %6 = load ptr, ptr %5, align 8, !dbg !114
  %7 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %6, i32 0, i32 1, !dbg !115
  %8 = load ptr, ptr %7, align 8, !dbg !115
  store ptr %8, ptr %3, align 8, !dbg !116
  call void @ck_pr_fence_unlock(), !dbg !117
  %9 = load ptr, ptr %2, align 8, !dbg !118
  %10 = load ptr, ptr %9, align 8, !dbg !118
  %11 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %10, i32 0, i32 0, !dbg !118
  call void @ck_pr_md_store_uint(ptr noundef %11, i32 noundef 0), !dbg !118
  %12 = load ptr, ptr %3, align 8, !dbg !119
  %13 = load ptr, ptr %2, align 8, !dbg !120
  store ptr %12, ptr %13, align 8, !dbg !121
  ret void, !dbg !122
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !123 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.ck_spinlock_clh, align 8
  %5 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !126, !DIExpression(), !132)
    #dbg_declare(ptr %3, !133, !DIExpression(), !134)
    #dbg_declare(ptr %4, !135, !DIExpression(), !136)
  call void @ck_spinlock_clh_init(ptr noundef @lock, ptr noundef %4), !dbg !137
  %6 = call noalias ptr @malloc(i64 noundef 48) #6, !dbg !138
  store ptr %6, ptr @nodes, align 8, !dbg !139
  store i32 0, ptr %3, align 4, !dbg !140
  br label %7, !dbg !142

7:                                                ; preds = %15, %0
  %8 = load i32, ptr %3, align 4, !dbg !143
  %9 = icmp slt i32 %8, 3, !dbg !145
  br i1 %9, label %10, label %18, !dbg !146

10:                                               ; preds = %7
    #dbg_declare(ptr %5, !147, !DIExpression(), !149)
  %11 = load ptr, ptr @nodes, align 8, !dbg !150
  %12 = load i32, ptr %3, align 4, !dbg !151
  %13 = sext i32 %12 to i64, !dbg !150
  %14 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %11, i64 %13, !dbg !150
  call void @ck_spinlock_clh_init(ptr noundef %5, ptr noundef %14), !dbg !152
  br label %15, !dbg !153

15:                                               ; preds = %10
  %16 = load i32, ptr %3, align 4, !dbg !154
  %17 = add nsw i32 %16, 1, !dbg !154
  store i32 %17, ptr %3, align 4, !dbg !154
  br label %7, !dbg !155, !llvm.loop !156

18:                                               ; preds = %7
  store i32 0, ptr %3, align 4, !dbg !158
  br label %19, !dbg !160

19:                                               ; preds = %33, %18
  %20 = load i32, ptr %3, align 4, !dbg !161
  %21 = icmp slt i32 %20, 3, !dbg !163
  br i1 %21, label %22, label %36, !dbg !164

22:                                               ; preds = %19
  %23 = load i32, ptr %3, align 4, !dbg !165
  %24 = sext i32 %23 to i64, !dbg !168
  %25 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %24, !dbg !168
  %26 = load i32, ptr %3, align 4, !dbg !169
  %27 = sext i32 %26 to i64, !dbg !170
  %28 = inttoptr i64 %27 to ptr, !dbg !171
  %29 = call i32 @pthread_create(ptr noundef %25, ptr noundef null, ptr noundef @run, ptr noundef %28) #7, !dbg !172
  %30 = icmp ne i32 %29, 0, !dbg !173
  br i1 %30, label %31, label %32, !dbg !174

31:                                               ; preds = %22
  call void @exit(i32 noundef 1) #8, !dbg !175
  unreachable, !dbg !175

32:                                               ; preds = %22
  br label %33, !dbg !177

33:                                               ; preds = %32
  %34 = load i32, ptr %3, align 4, !dbg !178
  %35 = add nsw i32 %34, 1, !dbg !178
  store i32 %35, ptr %3, align 4, !dbg !178
  br label %19, !dbg !179, !llvm.loop !180

36:                                               ; preds = %19
  store i32 0, ptr %3, align 4, !dbg !182
  br label %37, !dbg !184

37:                                               ; preds = %49, %36
  %38 = load i32, ptr %3, align 4, !dbg !185
  %39 = icmp slt i32 %38, 3, !dbg !187
  br i1 %39, label %40, label %52, !dbg !188

40:                                               ; preds = %37
  %41 = load i32, ptr %3, align 4, !dbg !189
  %42 = sext i32 %41 to i64, !dbg !192
  %43 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %42, !dbg !192
  %44 = load i64, ptr %43, align 8, !dbg !192
  %45 = call i32 @pthread_join(i64 noundef %44, ptr noundef null), !dbg !193
  %46 = icmp ne i32 %45, 0, !dbg !194
  br i1 %46, label %47, label %48, !dbg !195

47:                                               ; preds = %40
  call void @exit(i32 noundef 1) #8, !dbg !196
  unreachable, !dbg !196

48:                                               ; preds = %40
  br label %49, !dbg !198

49:                                               ; preds = %48
  %50 = load i32, ptr %3, align 4, !dbg !199
  %51 = add nsw i32 %50, 1, !dbg !199
  store i32 %51, ptr %3, align 4, !dbg !199
  br label %37, !dbg !200, !llvm.loop !201

52:                                               ; preds = %37
  %53 = load i32, ptr @x, align 4, !dbg !203
  %54 = icmp eq i32 %53, 3, !dbg !203
  br i1 %54, label %55, label %59, !dbg !203

55:                                               ; preds = %52
  %56 = load i32, ptr @y, align 4, !dbg !203
  %57 = icmp eq i32 %56, 3, !dbg !203
  br i1 %57, label %58, label %59, !dbg !206

58:                                               ; preds = %55
  br label %60, !dbg !206

59:                                               ; preds = %55, %52
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 61, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !203
  unreachable, !dbg !203

60:                                               ; preds = %58
  %61 = load ptr, ptr @nodes, align 8, !dbg !207
  call void @free(ptr noundef %61) #7, !dbg !208
  ret i32 0, !dbg !209
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_clh_init(ptr noundef %0, ptr noundef %1) #0 !dbg !210 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !211, !DIExpression(), !212)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !213, !DIExpression(), !214)
  %5 = load ptr, ptr %4, align 8, !dbg !215
  %6 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %5, i32 0, i32 1, !dbg !216
  store ptr null, ptr %6, align 8, !dbg !217
  %7 = load ptr, ptr %4, align 8, !dbg !218
  %8 = getelementptr inbounds %struct.ck_spinlock_clh, ptr %7, i32 0, i32 0, !dbg !219
  store i32 0, ptr %8, align 8, !dbg !220
  %9 = load ptr, ptr %4, align 8, !dbg !221
  %10 = load ptr, ptr %3, align 8, !dbg !222
  store ptr %9, ptr %10, align 8, !dbg !223
  call void @ck_pr_barrier(), !dbg !224
  ret void, !dbg !225
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_store_atomic() #0 !dbg !226 {
  call void @ck_pr_fence_strict_store_atomic(), !dbg !230
  ret void, !dbg !230
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @ck_pr_fas_ptr(ptr noundef %0, ptr noundef %1) #0 !dbg !231 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !235, !DIExpression(), !236)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !237, !DIExpression(), !236)
    #dbg_declare(ptr %5, !238, !DIExpression(), !236)
    #dbg_declare(ptr %6, !239, !DIExpression(), !236)
  %7 = load ptr, ptr %3, align 8, !dbg !236
  %8 = load ptr, ptr %4, align 8, !dbg !236
  %9 = call { ptr, ptr } asm sideeffect "1:ldxr $0, [$2]\0Astxr ${1:w}, $3, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, ptr %8) #7, !dbg !236, !srcloc !240
  %10 = extractvalue { ptr, ptr } %9, 0, !dbg !236
  %11 = extractvalue { ptr, ptr } %9, 1, !dbg !236
  store ptr %10, ptr %5, align 8, !dbg !236
  store ptr %11, ptr %6, align 8, !dbg !236
  %12 = load ptr, ptr %5, align 8, !dbg !236
  ret ptr %12, !dbg !236
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !241 {
  call void @ck_pr_fence_strict_load(), !dbg !242
  ret void, !dbg !242
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !243 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !249, !DIExpression(), !250)
    #dbg_declare(ptr %3, !251, !DIExpression(), !250)
  store i64 0, ptr %3, align 8, !dbg !250
  %4 = load ptr, ptr %2, align 8, !dbg !250
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #7, !dbg !250, !srcloc !252
  store i64 %5, ptr %3, align 8, !dbg !250
  %6 = load i64, ptr %3, align 8, !dbg !250
  %7 = trunc i64 %6 to i32, !dbg !250
  ret i32 %7, !dbg !250
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !253 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !254, !srcloc !255
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !257 {
  call void @ck_pr_fence_strict_lock(), !dbg !258
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_store_atomic() #0 !dbg !259 {
  call void asm sideeffect "dmb ishst", "r,~{memory}"(i32 0) #7, !dbg !260, !srcloc !261
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !262 {
  call void asm sideeffect "dmb ishld", "r,~{memory}"(i32 0) #7, !dbg !263, !srcloc !264
  ret void, !dbg !263
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !265 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #7, !dbg !266, !srcloc !267
  ret void, !dbg !266
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !268 {
  call void @ck_pr_fence_strict_unlock(), !dbg !269
  ret void, !dbg !269
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !270 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !273, !DIExpression(), !274)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !275, !DIExpression(), !274)
  %5 = load ptr, ptr %3, align 8, !dbg !274
  %6 = load ptr, ptr %3, align 8, !dbg !274
  %7 = load i32, ptr %4, align 4, !dbg !274
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #7, !dbg !274, !srcloc !276
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !277 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #7, !dbg !278, !srcloc !279
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !280 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !282, !srcloc !283
  ret void, !dbg !284
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!47, !48, !49, !50, !51, !52, !53}
!llvm.ident = !{!54}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !25, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/clhlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "0af09b1974609271dca9b2d2cb44f584")
!4 = !{!5, !8, !9, !18, !15, !21}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 76, baseType: !7)
!6 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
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
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!22 = !{!0, !23, !26, !32, !37, !43, !45}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !25, isLocal: false, isDefinition: true)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 248, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 31)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 192, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 24)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !3, line: 61, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 88, elements: !41)
!40 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!41 = !{!42}
!42 = !DISubrange(count: 11)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 11, type: !9, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 12, type: !9, isLocal: false, isDefinition: true)
!47 = !{i32 7, !"Dwarf Version", i32 5}
!48 = !{i32 2, !"Debug Info Version", i32 3}
!49 = !{i32 1, !"wchar_size", i32 4}
!50 = !{i32 8, !"PIC Level", i32 2}
!51 = !{i32 7, !"PIE Level", i32 2}
!52 = !{i32 7, !"uwtable", i32 2}
!53 = !{i32 7, !"frame-pointer", i32 1}
!54 = !{!"Debian clang version 19.1.7 (3+b1)"}
!55 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !56, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !58)
!56 = !DISubroutineType(types: !57)
!57 = !{!8, !8}
!58 = !{}
!59 = !DILocalVariable(name: "arg", arg: 1, scope: !55, file: !3, line: 14, type: !8)
!60 = !DILocation(line: 14, column: 17, scope: !55)
!61 = !DILocalVariable(name: "tid", scope: !55, file: !3, line: 16, type: !5)
!62 = !DILocation(line: 16, column: 14, scope: !55)
!63 = !DILocation(line: 16, column: 32, scope: !55)
!64 = !DILocation(line: 16, column: 21, scope: !55)
!65 = !DILocalVariable(name: "thread_node", scope: !55, file: !3, line: 18, type: !9)
!66 = !DILocation(line: 18, column: 24, scope: !55)
!67 = !DILocation(line: 18, column: 39, scope: !55)
!68 = !DILocation(line: 18, column: 45, scope: !55)
!69 = !DILocation(line: 20, column: 33, scope: !55)
!70 = !DILocation(line: 20, column: 5, scope: !55)
!71 = !DILocation(line: 22, column: 6, scope: !55)
!72 = !DILocation(line: 23, column: 6, scope: !55)
!73 = !DILocation(line: 25, column: 5, scope: !55)
!74 = !DILocation(line: 27, column: 5, scope: !55)
!75 = distinct !DISubprogram(name: "ck_spinlock_clh_lock", scope: !11, file: !11, line: 69, type: !76, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !78, !17}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!79 = !DILocalVariable(name: "queue", arg: 1, scope: !75, file: !11, line: 69, type: !78)
!80 = !DILocation(line: 69, column: 47, scope: !75)
!81 = !DILocalVariable(name: "thread", arg: 2, scope: !75, file: !11, line: 69, type: !17)
!82 = !DILocation(line: 69, column: 78, scope: !75)
!83 = !DILocalVariable(name: "previous", scope: !75, file: !11, line: 71, type: !17)
!84 = !DILocation(line: 71, column: 26, scope: !75)
!85 = !DILocation(line: 74, column: 2, scope: !75)
!86 = !DILocation(line: 74, column: 10, scope: !75)
!87 = !DILocation(line: 74, column: 15, scope: !75)
!88 = !DILocation(line: 75, column: 2, scope: !75)
!89 = !DILocation(line: 81, column: 27, scope: !75)
!90 = !DILocation(line: 81, column: 34, scope: !75)
!91 = !DILocation(line: 81, column: 13, scope: !75)
!92 = !DILocation(line: 81, column: 11, scope: !75)
!93 = !DILocation(line: 82, column: 21, scope: !75)
!94 = !DILocation(line: 82, column: 2, scope: !75)
!95 = !DILocation(line: 82, column: 10, scope: !75)
!96 = !DILocation(line: 82, column: 19, scope: !75)
!97 = !DILocation(line: 85, column: 2, scope: !75)
!98 = !DILocation(line: 86, column: 2, scope: !75)
!99 = !DILocation(line: 86, column: 9, scope: !75)
!100 = !DILocation(line: 86, column: 42, scope: !75)
!101 = !DILocation(line: 87, column: 3, scope: !75)
!102 = distinct !{!102, !98, !103, !104}
!103 = !DILocation(line: 87, column: 15, scope: !75)
!104 = !{!"llvm.loop.mustprogress"}
!105 = !DILocation(line: 89, column: 2, scope: !75)
!106 = !DILocation(line: 90, column: 2, scope: !75)
!107 = distinct !DISubprogram(name: "ck_spinlock_clh_unlock", scope: !11, file: !11, line: 94, type: !108, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!108 = !DISubroutineType(types: !109)
!109 = !{null, !78}
!110 = !DILocalVariable(name: "thread", arg: 1, scope: !107, file: !11, line: 94, type: !78)
!111 = !DILocation(line: 94, column: 49, scope: !107)
!112 = !DILocalVariable(name: "previous", scope: !107, file: !11, line: 96, type: !17)
!113 = !DILocation(line: 96, column: 26, scope: !107)
!114 = !DILocation(line: 105, column: 13, scope: !107)
!115 = !DILocation(line: 105, column: 24, scope: !107)
!116 = !DILocation(line: 105, column: 11, scope: !107)
!117 = !DILocation(line: 110, column: 2, scope: !107)
!118 = !DILocation(line: 111, column: 2, scope: !107)
!119 = !DILocation(line: 118, column: 12, scope: !107)
!120 = !DILocation(line: 118, column: 3, scope: !107)
!121 = !DILocation(line: 118, column: 10, scope: !107)
!122 = !DILocation(line: 119, column: 2, scope: !107)
!123 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 30, type: !124, scopeLine: 31, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !58)
!124 = !DISubroutineType(types: !125)
!125 = !{!25}
!126 = !DILocalVariable(name: "threads", scope: !123, file: !3, line: 32, type: !127)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !128, size: 192, elements: !130)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !129, line: 27, baseType: !20)
!129 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!130 = !{!131}
!131 = !DISubrange(count: 3)
!132 = !DILocation(line: 32, column: 15, scope: !123)
!133 = !DILocalVariable(name: "i", scope: !123, file: !3, line: 33, type: !25)
!134 = !DILocation(line: 33, column: 9, scope: !123)
!135 = !DILocalVariable(name: "unowned", scope: !123, file: !3, line: 35, type: !10)
!136 = !DILocation(line: 35, column: 23, scope: !123)
!137 = !DILocation(line: 36, column: 5, scope: !123)
!138 = !DILocation(line: 38, column: 34, scope: !123)
!139 = !DILocation(line: 38, column: 11, scope: !123)
!140 = !DILocation(line: 39, column: 12, scope: !141)
!141 = distinct !DILexicalBlock(scope: !123, file: !3, line: 39, column: 5)
!142 = !DILocation(line: 39, column: 10, scope: !141)
!143 = !DILocation(line: 39, column: 17, scope: !144)
!144 = distinct !DILexicalBlock(scope: !141, file: !3, line: 39, column: 5)
!145 = !DILocation(line: 39, column: 19, scope: !144)
!146 = !DILocation(line: 39, column: 5, scope: !141)
!147 = !DILocalVariable(name: "ptr", scope: !148, file: !3, line: 41, type: !9)
!148 = distinct !DILexicalBlock(scope: !144, file: !3, line: 40, column: 5)
!149 = !DILocation(line: 41, column: 28, scope: !148)
!150 = !DILocation(line: 42, column: 37, scope: !148)
!151 = !DILocation(line: 42, column: 43, scope: !148)
!152 = !DILocation(line: 42, column: 9, scope: !148)
!153 = !DILocation(line: 43, column: 5, scope: !148)
!154 = !DILocation(line: 39, column: 32, scope: !144)
!155 = !DILocation(line: 39, column: 5, scope: !144)
!156 = distinct !{!156, !146, !157, !104}
!157 = !DILocation(line: 43, column: 5, scope: !141)
!158 = !DILocation(line: 45, column: 12, scope: !159)
!159 = distinct !DILexicalBlock(scope: !123, file: !3, line: 45, column: 5)
!160 = !DILocation(line: 45, column: 10, scope: !159)
!161 = !DILocation(line: 45, column: 17, scope: !162)
!162 = distinct !DILexicalBlock(scope: !159, file: !3, line: 45, column: 5)
!163 = !DILocation(line: 45, column: 19, scope: !162)
!164 = !DILocation(line: 45, column: 5, scope: !159)
!165 = !DILocation(line: 47, column: 37, scope: !166)
!166 = distinct !DILexicalBlock(scope: !167, file: !3, line: 47, column: 13)
!167 = distinct !DILexicalBlock(scope: !162, file: !3, line: 46, column: 5)
!168 = !DILocation(line: 47, column: 29, scope: !166)
!169 = !DILocation(line: 47, column: 69, scope: !166)
!170 = !DILocation(line: 47, column: 60, scope: !166)
!171 = !DILocation(line: 47, column: 52, scope: !166)
!172 = !DILocation(line: 47, column: 13, scope: !166)
!173 = !DILocation(line: 47, column: 72, scope: !166)
!174 = !DILocation(line: 47, column: 13, scope: !167)
!175 = !DILocation(line: 49, column: 13, scope: !176)
!176 = distinct !DILexicalBlock(scope: !166, file: !3, line: 48, column: 9)
!177 = !DILocation(line: 51, column: 5, scope: !167)
!178 = !DILocation(line: 45, column: 32, scope: !162)
!179 = !DILocation(line: 45, column: 5, scope: !162)
!180 = distinct !{!180, !164, !181, !104}
!181 = !DILocation(line: 51, column: 5, scope: !159)
!182 = !DILocation(line: 53, column: 12, scope: !183)
!183 = distinct !DILexicalBlock(scope: !123, file: !3, line: 53, column: 5)
!184 = !DILocation(line: 53, column: 10, scope: !183)
!185 = !DILocation(line: 53, column: 17, scope: !186)
!186 = distinct !DILexicalBlock(scope: !183, file: !3, line: 53, column: 5)
!187 = !DILocation(line: 53, column: 19, scope: !186)
!188 = !DILocation(line: 53, column: 5, scope: !183)
!189 = !DILocation(line: 55, column: 34, scope: !190)
!190 = distinct !DILexicalBlock(scope: !191, file: !3, line: 55, column: 13)
!191 = distinct !DILexicalBlock(scope: !186, file: !3, line: 54, column: 5)
!192 = !DILocation(line: 55, column: 26, scope: !190)
!193 = !DILocation(line: 55, column: 13, scope: !190)
!194 = !DILocation(line: 55, column: 44, scope: !190)
!195 = !DILocation(line: 55, column: 13, scope: !191)
!196 = !DILocation(line: 57, column: 13, scope: !197)
!197 = distinct !DILexicalBlock(scope: !190, file: !3, line: 56, column: 9)
!198 = !DILocation(line: 59, column: 5, scope: !191)
!199 = !DILocation(line: 53, column: 32, scope: !186)
!200 = !DILocation(line: 53, column: 5, scope: !186)
!201 = distinct !{!201, !188, !202, !104}
!202 = !DILocation(line: 59, column: 5, scope: !183)
!203 = !DILocation(line: 61, column: 5, scope: !204)
!204 = distinct !DILexicalBlock(scope: !205, file: !3, line: 61, column: 5)
!205 = distinct !DILexicalBlock(scope: !123, file: !3, line: 61, column: 5)
!206 = !DILocation(line: 61, column: 5, scope: !205)
!207 = !DILocation(line: 63, column: 10, scope: !123)
!208 = !DILocation(line: 63, column: 5, scope: !123)
!209 = !DILocation(line: 65, column: 5, scope: !123)
!210 = distinct !DISubprogram(name: "ck_spinlock_clh_init", scope: !11, file: !11, line: 46, type: !76, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!211 = !DILocalVariable(name: "lock", arg: 1, scope: !210, file: !11, line: 46, type: !78)
!212 = !DILocation(line: 46, column: 47, scope: !210)
!213 = !DILocalVariable(name: "unowned", arg: 2, scope: !210, file: !11, line: 46, type: !17)
!214 = !DILocation(line: 46, column: 77, scope: !210)
!215 = !DILocation(line: 49, column: 2, scope: !210)
!216 = !DILocation(line: 49, column: 11, scope: !210)
!217 = !DILocation(line: 49, column: 20, scope: !210)
!218 = !DILocation(line: 50, column: 2, scope: !210)
!219 = !DILocation(line: 50, column: 11, scope: !210)
!220 = !DILocation(line: 50, column: 16, scope: !210)
!221 = !DILocation(line: 51, column: 10, scope: !210)
!222 = !DILocation(line: 51, column: 3, scope: !210)
!223 = !DILocation(line: 51, column: 8, scope: !210)
!224 = !DILocation(line: 52, column: 2, scope: !210)
!225 = !DILocation(line: 53, column: 2, scope: !210)
!226 = distinct !DISubprogram(name: "ck_pr_fence_store_atomic", scope: !227, file: !227, line: 112, type: !228, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!227 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!228 = !DISubroutineType(types: !229)
!229 = !{null}
!230 = !DILocation(line: 112, column: 1, scope: !226)
!231 = distinct !DISubprogram(name: "ck_pr_fas_ptr", scope: !232, file: !232, line: 183, type: !233, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!232 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!233 = !DISubroutineType(types: !234)
!234 = !{!8, !8, !8}
!235 = !DILocalVariable(name: "target", arg: 1, scope: !231, file: !232, line: 183, type: !8)
!236 = !DILocation(line: 183, column: 1, scope: !231)
!237 = !DILocalVariable(name: "v", arg: 2, scope: !231, file: !232, line: 183, type: !8)
!238 = !DILocalVariable(name: "previous", scope: !231, file: !232, line: 183, type: !8)
!239 = !DILocalVariable(name: "tmp", scope: !231, file: !232, line: 183, type: !8)
!240 = !{i64 2147766297, i64 2147766410, i64 2147766481}
!241 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !227, file: !227, line: 116, type: !228, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!242 = !DILocation(line: 116, column: 1, scope: !241)
!243 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !244, file: !244, line: 123, type: !245, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!244 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!245 = !DISubroutineType(types: !246)
!246 = !{!15, !247}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 64)
!248 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!249 = !DILocalVariable(name: "target", arg: 1, scope: !243, file: !244, line: 123, type: !247)
!250 = !DILocation(line: 123, column: 1, scope: !243)
!251 = !DILocalVariable(name: "r", scope: !243, file: !244, line: 123, type: !7)
!252 = !{i64 2147722791}
!253 = distinct !DISubprogram(name: "ck_pr_stall", scope: !244, file: !244, line: 50, type: !228, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!254 = !DILocation(line: 53, column: 2, scope: !253)
!255 = !{i64 224013}
!256 = !DILocation(line: 54, column: 2, scope: !253)
!257 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !227, file: !227, line: 122, type: !228, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!258 = !DILocation(line: 122, column: 1, scope: !257)
!259 = distinct !DISubprogram(name: "ck_pr_fence_strict_store_atomic", scope: !244, file: !244, line: 71, type: !228, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!260 = !DILocation(line: 71, column: 1, scope: !259)
!261 = !{i64 2147717685}
!262 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !244, file: !244, line: 75, type: !228, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!263 = !DILocation(line: 75, column: 1, scope: !262)
!264 = !{i64 2147718749}
!265 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !244, file: !244, line: 81, type: !228, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!266 = !DILocation(line: 81, column: 1, scope: !265)
!267 = !{i64 2147720313}
!268 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !227, file: !227, line: 123, type: !228, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!269 = !DILocation(line: 123, column: 1, scope: !268)
!270 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !244, file: !244, line: 168, type: !271, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !21, !15}
!273 = !DILocalVariable(name: "target", arg: 1, scope: !270, file: !244, line: 168, type: !21)
!274 = !DILocation(line: 168, column: 1, scope: !270)
!275 = !DILocalVariable(name: "v", arg: 2, scope: !270, file: !244, line: 168, type: !15)
!276 = !{i64 2147726478}
!277 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !244, file: !244, line: 82, type: !228, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!278 = !DILocation(line: 82, column: 1, scope: !277)
!279 = !{i64 2147720570}
!280 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !281, file: !281, line: 37, type: !228, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!281 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!282 = !DILocation(line: 40, column: 2, scope: !280)
!283 = !{i64 377739}
!284 = !DILocation(line: 41, column: 2, scope: !280)
