; ModuleID = 'benchmarks/ck/caslock.c'
source_filename = "benchmarks/ck/caslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_cas = type { i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !15
@lock = dso_local global %struct.ck_spinlock_cas zeroinitializer, align 4, !dbg !35
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/caslock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !29

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !50 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !54, !DIExpression(), !55)
    #dbg_declare(ptr %3, !56, !DIExpression(), !57)
  %5 = load ptr, ptr %2, align 8, !dbg !58
  %6 = ptrtoint ptr %5 to i64, !dbg !59
  store i64 %6, ptr %3, align 8, !dbg !57
  %7 = load i64, ptr %3, align 8, !dbg !60
  %8 = icmp eq i64 %7, 2, !dbg !62
  br i1 %8, label %9, label %15, !dbg !63

9:                                                ; preds = %1
    #dbg_declare(ptr %4, !64, !DIExpression(), !67)
  %10 = call i1 @ck_spinlock_cas_trylock(ptr noundef @lock), !dbg !68
  %11 = zext i1 %10 to i8, !dbg !67
  store i8 %11, ptr %4, align 1, !dbg !67
  %12 = load i8, ptr %4, align 1, !dbg !69
  %13 = trunc i8 %12 to i1, !dbg !69
  %14 = zext i1 %13 to i32, !dbg !69
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !70
  br label %16, !dbg !71

15:                                               ; preds = %1
  call void @ck_spinlock_cas_lock(ptr noundef @lock), !dbg !72
  br label %16

16:                                               ; preds = %15, %9
  %17 = load i32, ptr @x, align 4, !dbg !74
  %18 = add nsw i32 %17, 1, !dbg !74
  store i32 %18, ptr @x, align 4, !dbg !74
  %19 = load i32, ptr @y, align 4, !dbg !75
  %20 = add nsw i32 %19, 1, !dbg !75
  store i32 %20, ptr @y, align 4, !dbg !75
  call void @ck_spinlock_cas_unlock(ptr noundef @lock), !dbg !76
  ret ptr null, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_spinlock_cas_trylock(ptr noundef %0) #0 !dbg !78 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !82, !DIExpression(), !83)
    #dbg_declare(ptr %3, !84, !DIExpression(), !85)
  %4 = load ptr, ptr %2, align 8, !dbg !86
  %5 = getelementptr inbounds %struct.ck_spinlock_cas, ptr %4, i32 0, i32 0, !dbg !87
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 1), !dbg !88
  store i32 %6, ptr %3, align 4, !dbg !89
  call void @ck_pr_fence_lock(), !dbg !90
  %7 = load i32, ptr %3, align 4, !dbg !91
  %8 = icmp ne i32 %7, 0, !dbg !92
  %9 = xor i1 %8, true, !dbg !92
  ret i1 %9, !dbg !93
}

declare void @__VERIFIER_assume(i32 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_cas_lock(ptr noundef %0) #0 !dbg !94 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !97, !DIExpression(), !98)
  br label %3, !dbg !99

3:                                                ; preds = %16, %1
  %4 = load ptr, ptr %2, align 8, !dbg !100
  %5 = getelementptr inbounds %struct.ck_spinlock_cas, ptr %4, i32 0, i32 0, !dbg !101
  %6 = call i1 @ck_pr_cas_uint(ptr noundef %5, i32 noundef 0, i32 noundef 1), !dbg !102
  %7 = zext i1 %6 to i32, !dbg !102
  %8 = icmp eq i32 %7, 0, !dbg !103
  br i1 %8, label %9, label %17, !dbg !99

9:                                                ; preds = %3
  br label %10, !dbg !104

10:                                               ; preds = %15, %9
  %11 = load ptr, ptr %2, align 8, !dbg !106
  %12 = getelementptr inbounds %struct.ck_spinlock_cas, ptr %11, i32 0, i32 0, !dbg !106
  %13 = call i32 @ck_pr_md_load_uint(ptr noundef %12), !dbg !106
  %14 = icmp eq i32 %13, 1, !dbg !107
  br i1 %14, label %15, label %16, !dbg !104

15:                                               ; preds = %10
  call void @ck_pr_stall(), !dbg !108
  br label %10, !dbg !104, !llvm.loop !109

16:                                               ; preds = %10
  br label %3, !dbg !99, !llvm.loop !112

17:                                               ; preds = %3
  call void @ck_pr_fence_lock(), !dbg !114
  ret void, !dbg !115
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_cas_unlock(ptr noundef %0) #0 !dbg !116 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !117, !DIExpression(), !118)
  call void @ck_pr_fence_unlock(), !dbg !119
  %3 = load ptr, ptr %2, align 8, !dbg !120
  %4 = getelementptr inbounds %struct.ck_spinlock_cas, ptr %3, i32 0, i32 0, !dbg !120
  call void @ck_pr_md_store_uint(ptr noundef %4, i32 noundef 0), !dbg !120
  ret void, !dbg !121
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !122 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !125, !DIExpression(), !131)
    #dbg_declare(ptr %3, !132, !DIExpression(), !133)
  call void @ck_spinlock_cas_init(ptr noundef @lock), !dbg !134
  store i32 0, ptr %3, align 4, !dbg !135
  br label %4, !dbg !137

4:                                                ; preds = %18, %0
  %5 = load i32, ptr %3, align 4, !dbg !138
  %6 = icmp slt i32 %5, 3, !dbg !140
  br i1 %6, label %7, label %21, !dbg !141

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4, !dbg !142
  %9 = sext i32 %8 to i64, !dbg !145
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !145
  %11 = load i32, ptr %3, align 4, !dbg !146
  %12 = sext i32 %11 to i64, !dbg !147
  %13 = inttoptr i64 %12 to ptr, !dbg !148
  %14 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %13) #5, !dbg !149
  %15 = icmp ne i32 %14, 0, !dbg !150
  br i1 %15, label %16, label %17, !dbg !151

16:                                               ; preds = %7
  call void @exit(i32 noundef 1) #6, !dbg !152
  unreachable, !dbg !152

17:                                               ; preds = %7
  br label %18, !dbg !154

18:                                               ; preds = %17
  %19 = load i32, ptr %3, align 4, !dbg !155
  %20 = add nsw i32 %19, 1, !dbg !155
  store i32 %20, ptr %3, align 4, !dbg !155
  br label %4, !dbg !156, !llvm.loop !157

21:                                               ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !159
  br label %22, !dbg !161

22:                                               ; preds = %34, %21
  %23 = load i32, ptr %3, align 4, !dbg !162
  %24 = icmp slt i32 %23, 3, !dbg !164
  br i1 %24, label %25, label %37, !dbg !165

25:                                               ; preds = %22
  %26 = load i32, ptr %3, align 4, !dbg !166
  %27 = sext i32 %26 to i64, !dbg !169
  %28 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %27, !dbg !169
  %29 = load i64, ptr %28, align 8, !dbg !169
  %30 = call i32 @pthread_join(i64 noundef %29, ptr noundef null), !dbg !170
  %31 = icmp ne i32 %30, 0, !dbg !171
  br i1 %31, label %32, label %33, !dbg !172

32:                                               ; preds = %25
  call void @exit(i32 noundef 1) #6, !dbg !173
  unreachable, !dbg !173

33:                                               ; preds = %25
  br label %34, !dbg !175

34:                                               ; preds = %33
  %35 = load i32, ptr %3, align 4, !dbg !176
  %36 = add nsw i32 %35, 1, !dbg !176
  store i32 %36, ptr %3, align 4, !dbg !176
  br label %22, !dbg !177, !llvm.loop !178

37:                                               ; preds = %22
  %38 = load i32, ptr @x, align 4, !dbg !180
  %39 = icmp eq i32 %38, 3, !dbg !180
  br i1 %39, label %40, label %44, !dbg !180

40:                                               ; preds = %37
  %41 = load i32, ptr @y, align 4, !dbg !180
  %42 = icmp eq i32 %41, 3, !dbg !180
  br i1 %42, label %43, label %44, !dbg !183

43:                                               ; preds = %40
  br label %45, !dbg !183

44:                                               ; preds = %40, %37
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 59, ptr noundef @__PRETTY_FUNCTION__.main) #7, !dbg !180
  unreachable, !dbg !180

45:                                               ; preds = %43
  ret i32 0, !dbg !184
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_cas_init(ptr noundef %0) #0 !dbg !185 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !186, !DIExpression(), !187)
  %3 = load ptr, ptr %2, align 8, !dbg !188
  %4 = getelementptr inbounds %struct.ck_spinlock_cas, ptr %3, i32 0, i32 0, !dbg !189
  store i32 0, ptr %4, align 4, !dbg !190
  call void @ck_pr_barrier(), !dbg !191
  ret void, !dbg !192
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #1

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !193 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !197, !DIExpression(), !198)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !199, !DIExpression(), !198)
    #dbg_declare(ptr %5, !200, !DIExpression(), !198)
    #dbg_declare(ptr %6, !201, !DIExpression(), !198)
  %7 = load ptr, ptr %3, align 8, !dbg !198
  %8 = load i32, ptr %4, align 4, !dbg !198
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !198, !srcloc !202
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !198
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !198
  store i32 %10, ptr %5, align 4, !dbg !198
  store i32 %11, ptr %6, align 4, !dbg !198
  %12 = load i32, ptr %5, align 4, !dbg !198
  ret i32 %12, !dbg !198
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !203 {
  call void @ck_pr_fence_strict_lock(), !dbg !207
  ret void, !dbg !207
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !208 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !210, !srcloc !211
  ret void, !dbg !210
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_uint(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !212 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !215, !DIExpression(), !216)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !217, !DIExpression(), !216)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !218, !DIExpression(), !216)
    #dbg_declare(ptr %7, !219, !DIExpression(), !216)
    #dbg_declare(ptr %8, !220, !DIExpression(), !216)
  %9 = load ptr, ptr %4, align 8, !dbg !216
  %10 = load i32, ptr %6, align 4, !dbg !216
  %11 = load i32, ptr %5, align 4, !dbg !216
  %12 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Acmp  ${0:w}, ${4:w}\0Ab.ne 2f\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %9, i32 %10, i32 %11) #5, !dbg !216, !srcloc !221
  %13 = extractvalue { i32, i32 } %12, 0, !dbg !216
  %14 = extractvalue { i32, i32 } %12, 1, !dbg !216
  store i32 %13, ptr %7, align 4, !dbg !216
  store i32 %14, ptr %8, align 4, !dbg !216
  %15 = load i32, ptr %7, align 4, !dbg !216
  %16 = load i32, ptr %5, align 4, !dbg !216
  %17 = icmp eq i32 %15, %16, !dbg !216
  ret i1 %17, !dbg !216
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !222 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !227, !DIExpression(), !228)
    #dbg_declare(ptr %3, !229, !DIExpression(), !228)
  store i64 0, ptr %3, align 8, !dbg !228
  %4 = load ptr, ptr %2, align 8, !dbg !228
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #5, !dbg !228, !srcloc !230
  store i64 %5, ptr %3, align 8, !dbg !228
  %6 = load i64, ptr %3, align 8, !dbg !228
  %7 = trunc i64 %6 to i32, !dbg !228
  ret i32 %7, !dbg !228
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !231 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !232, !srcloc !233
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !235 {
  call void @ck_pr_fence_strict_unlock(), !dbg !236
  ret void, !dbg !236
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !237 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !240, !DIExpression(), !241)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !242, !DIExpression(), !241)
  %5 = load ptr, ptr %3, align 8, !dbg !241
  %6 = load ptr, ptr %3, align 8, !dbg !241
  %7 = load i32, ptr %4, align 4, !dbg !241
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #5, !dbg !241, !srcloc !243
  ret void, !dbg !241
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !244 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !245, !srcloc !246
  ret void, !dbg !245
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !247 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !249, !srcloc !250
  ret void, !dbg !251
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { nounwind }
attributes #6 = { noreturn nounwind }
attributes #7 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!42, !43, !44, !45, !46, !47, !48}
!llvm.ident = !{!49}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 15, type: !17, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/caslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "eaf093b9cc44413a628cfc72d3a4aa19")
!4 = !{!5, !8, !9, !12, !13}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 76, baseType: !7)
!6 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!11 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!14 = !{!0, !15, !18, !24, !29, !35}
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 15, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 248, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 31)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 192, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 24)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 88, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 11)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 14, type: !37, isLocal: false, isDefinition: true)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_cas_t", file: !38, line: 44, baseType: !39)
!38 = !DIFile(filename: "ck/include/spinlock/cas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ce076f374c67b364c8434ea638760107")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_cas", file: !38, line: 41, size: 32, elements: !40)
!40 = !{!41}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !39, file: !38, line: 42, baseType: !12, size: 32)
!42 = !{i32 7, !"Dwarf Version", i32 5}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{i32 8, !"PIC Level", i32 2}
!46 = !{i32 7, !"PIE Level", i32 2}
!47 = !{i32 7, !"uwtable", i32 2}
!48 = !{i32 7, !"frame-pointer", i32 1}
!49 = !{!"Debian clang version 19.1.7 (3+b1)"}
!50 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 17, type: !51, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !53)
!51 = !DISubroutineType(types: !52)
!52 = !{!8, !8}
!53 = !{}
!54 = !DILocalVariable(name: "arg", arg: 1, scope: !50, file: !3, line: 17, type: !8)
!55 = !DILocation(line: 17, column: 17, scope: !50)
!56 = !DILocalVariable(name: "tid", scope: !50, file: !3, line: 20, type: !5)
!57 = !DILocation(line: 20, column: 14, scope: !50)
!58 = !DILocation(line: 20, column: 32, scope: !50)
!59 = !DILocation(line: 20, column: 21, scope: !50)
!60 = !DILocation(line: 24, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !50, file: !3, line: 24, column: 9)
!62 = !DILocation(line: 24, column: 13, scope: !61)
!63 = !DILocation(line: 24, column: 9, scope: !50)
!64 = !DILocalVariable(name: "acquired", scope: !65, file: !3, line: 26, type: !66)
!65 = distinct !DILexicalBlock(scope: !61, file: !3, line: 25, column: 5)
!66 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!67 = !DILocation(line: 26, column: 14, scope: !65)
!68 = !DILocation(line: 26, column: 25, scope: !65)
!69 = !DILocation(line: 27, column: 27, scope: !65)
!70 = !DILocation(line: 27, column: 9, scope: !65)
!71 = !DILocation(line: 28, column: 5, scope: !65)
!72 = !DILocation(line: 31, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !61, file: !3, line: 30, column: 5)
!74 = !DILocation(line: 34, column: 6, scope: !50)
!75 = !DILocation(line: 35, column: 6, scope: !50)
!76 = !DILocation(line: 36, column: 5, scope: !50)
!77 = !DILocation(line: 37, column: 5, scope: !50)
!78 = distinct !DISubprogram(name: "ck_spinlock_cas_trylock", scope: !38, file: !38, line: 58, type: !79, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!79 = !DISubroutineType(types: !80)
!80 = !{!66, !81}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!82 = !DILocalVariable(name: "lock", arg: 1, scope: !78, file: !38, line: 58, type: !81)
!83 = !DILocation(line: 58, column: 49, scope: !78)
!84 = !DILocalVariable(name: "value", scope: !78, file: !38, line: 60, type: !12)
!85 = !DILocation(line: 60, column: 15, scope: !78)
!86 = !DILocation(line: 62, column: 26, scope: !78)
!87 = !DILocation(line: 62, column: 32, scope: !78)
!88 = !DILocation(line: 62, column: 10, scope: !78)
!89 = !DILocation(line: 62, column: 8, scope: !78)
!90 = !DILocation(line: 63, column: 2, scope: !78)
!91 = !DILocation(line: 64, column: 10, scope: !78)
!92 = !DILocation(line: 64, column: 9, scope: !78)
!93 = !DILocation(line: 64, column: 2, scope: !78)
!94 = distinct !DISubprogram(name: "ck_spinlock_cas_lock", scope: !38, file: !38, line: 77, type: !95, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !81}
!97 = !DILocalVariable(name: "lock", arg: 1, scope: !94, file: !38, line: 77, type: !81)
!98 = !DILocation(line: 77, column: 46, scope: !94)
!99 = !DILocation(line: 80, column: 2, scope: !94)
!100 = !DILocation(line: 80, column: 25, scope: !94)
!101 = !DILocation(line: 80, column: 31, scope: !94)
!102 = !DILocation(line: 80, column: 9, scope: !94)
!103 = !DILocation(line: 80, column: 51, scope: !94)
!104 = !DILocation(line: 81, column: 3, scope: !105)
!105 = distinct !DILexicalBlock(scope: !94, file: !38, line: 80, column: 61)
!106 = !DILocation(line: 81, column: 10, scope: !105)
!107 = !DILocation(line: 81, column: 40, scope: !105)
!108 = !DILocation(line: 82, column: 4, scope: !105)
!109 = distinct !{!109, !104, !110, !111}
!110 = !DILocation(line: 82, column: 16, scope: !105)
!111 = !{!"llvm.loop.mustprogress"}
!112 = distinct !{!112, !99, !113, !111}
!113 = !DILocation(line: 83, column: 2, scope: !94)
!114 = !DILocation(line: 85, column: 2, scope: !94)
!115 = !DILocation(line: 86, column: 2, scope: !94)
!116 = distinct !DISubprogram(name: "ck_spinlock_cas_unlock", scope: !38, file: !38, line: 102, type: !95, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!117 = !DILocalVariable(name: "lock", arg: 1, scope: !116, file: !38, line: 102, type: !81)
!118 = !DILocation(line: 102, column: 48, scope: !116)
!119 = !DILocation(line: 106, column: 2, scope: !116)
!120 = !DILocation(line: 107, column: 2, scope: !116)
!121 = !DILocation(line: 108, column: 2, scope: !116)
!122 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 40, type: !123, scopeLine: 41, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !53)
!123 = !DISubroutineType(types: !124)
!124 = !{!17}
!125 = !DILocalVariable(name: "threads", scope: !122, file: !3, line: 42, type: !126)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !127, size: 192, elements: !129)
!127 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !128, line: 27, baseType: !11)
!128 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!129 = !{!130}
!130 = !DISubrange(count: 3)
!131 = !DILocation(line: 42, column: 15, scope: !122)
!132 = !DILocalVariable(name: "i", scope: !122, file: !3, line: 43, type: !17)
!133 = !DILocation(line: 43, column: 9, scope: !122)
!134 = !DILocation(line: 44, column: 5, scope: !122)
!135 = !DILocation(line: 45, column: 12, scope: !136)
!136 = distinct !DILexicalBlock(scope: !122, file: !3, line: 45, column: 5)
!137 = !DILocation(line: 45, column: 10, scope: !136)
!138 = !DILocation(line: 45, column: 17, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !3, line: 45, column: 5)
!140 = !DILocation(line: 45, column: 19, scope: !139)
!141 = !DILocation(line: 45, column: 5, scope: !136)
!142 = !DILocation(line: 47, column: 37, scope: !143)
!143 = distinct !DILexicalBlock(scope: !144, file: !3, line: 47, column: 13)
!144 = distinct !DILexicalBlock(scope: !139, file: !3, line: 46, column: 5)
!145 = !DILocation(line: 47, column: 29, scope: !143)
!146 = !DILocation(line: 47, column: 69, scope: !143)
!147 = !DILocation(line: 47, column: 60, scope: !143)
!148 = !DILocation(line: 47, column: 52, scope: !143)
!149 = !DILocation(line: 47, column: 13, scope: !143)
!150 = !DILocation(line: 47, column: 72, scope: !143)
!151 = !DILocation(line: 47, column: 13, scope: !144)
!152 = !DILocation(line: 49, column: 13, scope: !153)
!153 = distinct !DILexicalBlock(scope: !143, file: !3, line: 48, column: 9)
!154 = !DILocation(line: 51, column: 5, scope: !144)
!155 = !DILocation(line: 45, column: 32, scope: !139)
!156 = !DILocation(line: 45, column: 5, scope: !139)
!157 = distinct !{!157, !141, !158, !111}
!158 = !DILocation(line: 51, column: 5, scope: !136)
!159 = !DILocation(line: 52, column: 12, scope: !160)
!160 = distinct !DILexicalBlock(scope: !122, file: !3, line: 52, column: 5)
!161 = !DILocation(line: 52, column: 10, scope: !160)
!162 = !DILocation(line: 52, column: 17, scope: !163)
!163 = distinct !DILexicalBlock(scope: !160, file: !3, line: 52, column: 5)
!164 = !DILocation(line: 52, column: 19, scope: !163)
!165 = !DILocation(line: 52, column: 5, scope: !160)
!166 = !DILocation(line: 54, column: 34, scope: !167)
!167 = distinct !DILexicalBlock(scope: !168, file: !3, line: 54, column: 13)
!168 = distinct !DILexicalBlock(scope: !163, file: !3, line: 53, column: 5)
!169 = !DILocation(line: 54, column: 26, scope: !167)
!170 = !DILocation(line: 54, column: 13, scope: !167)
!171 = !DILocation(line: 54, column: 44, scope: !167)
!172 = !DILocation(line: 54, column: 13, scope: !168)
!173 = !DILocation(line: 56, column: 13, scope: !174)
!174 = distinct !DILexicalBlock(scope: !167, file: !3, line: 55, column: 9)
!175 = !DILocation(line: 58, column: 5, scope: !168)
!176 = !DILocation(line: 52, column: 32, scope: !163)
!177 = !DILocation(line: 52, column: 5, scope: !163)
!178 = distinct !{!178, !165, !179, !111}
!179 = !DILocation(line: 58, column: 5, scope: !160)
!180 = !DILocation(line: 59, column: 5, scope: !181)
!181 = distinct !DILexicalBlock(scope: !182, file: !3, line: 59, column: 5)
!182 = distinct !DILexicalBlock(scope: !122, file: !3, line: 59, column: 5)
!183 = !DILocation(line: 59, column: 5, scope: !182)
!184 = !DILocation(line: 60, column: 5, scope: !122)
!185 = distinct !DISubprogram(name: "ck_spinlock_cas_init", scope: !38, file: !38, line: 49, type: !95, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!186 = !DILocalVariable(name: "lock", arg: 1, scope: !185, file: !38, line: 49, type: !81)
!187 = !DILocation(line: 49, column: 46, scope: !185)
!188 = !DILocation(line: 52, column: 2, scope: !185)
!189 = !DILocation(line: 52, column: 8, scope: !185)
!190 = !DILocation(line: 52, column: 14, scope: !185)
!191 = !DILocation(line: 53, column: 2, scope: !185)
!192 = !DILocation(line: 54, column: 2, scope: !185)
!193 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !194, file: !194, line: 185, type: !195, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!194 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!195 = !DISubroutineType(types: !196)
!196 = !{!12, !13, !12}
!197 = !DILocalVariable(name: "target", arg: 1, scope: !193, file: !194, line: 185, type: !13)
!198 = !DILocation(line: 185, column: 1, scope: !193)
!199 = !DILocalVariable(name: "v", arg: 2, scope: !193, file: !194, line: 185, type: !12)
!200 = !DILocalVariable(name: "previous", scope: !193, file: !194, line: 185, type: !12)
!201 = !DILocalVariable(name: "tmp", scope: !193, file: !194, line: 185, type: !12)
!202 = !{i64 2147767978, i64 2147768091, i64 2147768162}
!203 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !204, file: !204, line: 122, type: !205, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!204 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!205 = !DISubroutineType(types: !206)
!206 = !{null}
!207 = !DILocation(line: 122, column: 1, scope: !203)
!208 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !209, file: !209, line: 81, type: !205, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!209 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!210 = !DILocation(line: 81, column: 1, scope: !208)
!211 = !{i64 2147720327}
!212 = distinct !DISubprogram(name: "ck_pr_cas_uint", scope: !194, file: !194, line: 152, type: !213, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!213 = !DISubroutineType(types: !214)
!214 = !{!66, !13, !12, !12}
!215 = !DILocalVariable(name: "target", arg: 1, scope: !212, file: !194, line: 152, type: !13)
!216 = !DILocation(line: 152, column: 1, scope: !212)
!217 = !DILocalVariable(name: "compare", arg: 2, scope: !212, file: !194, line: 152, type: !12)
!218 = !DILocalVariable(name: "set", arg: 3, scope: !212, file: !194, line: 152, type: !12)
!219 = !DILocalVariable(name: "previous", scope: !212, file: !194, line: 152, type: !12)
!220 = !DILocalVariable(name: "tmp", scope: !212, file: !194, line: 152, type: !12)
!221 = !{i64 2147752297, i64 2147752412, i64 2147752478, i64 2147752531, i64 2147752603, i64 2147752661}
!222 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !209, file: !209, line: 123, type: !223, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!223 = !DISubroutineType(types: !224)
!224 = !{!12, !225}
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 64)
!226 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!227 = !DILocalVariable(name: "target", arg: 1, scope: !222, file: !209, line: 123, type: !225)
!228 = !DILocation(line: 123, column: 1, scope: !222)
!229 = !DILocalVariable(name: "r", scope: !222, file: !209, line: 123, type: !7)
!230 = !{i64 2147722805}
!231 = distinct !DISubprogram(name: "ck_pr_stall", scope: !209, file: !209, line: 50, type: !205, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!232 = !DILocation(line: 53, column: 2, scope: !231)
!233 = !{i64 224027}
!234 = !DILocation(line: 54, column: 2, scope: !231)
!235 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !204, file: !204, line: 123, type: !205, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!236 = !DILocation(line: 123, column: 1, scope: !235)
!237 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !209, file: !209, line: 168, type: !238, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!238 = !DISubroutineType(types: !239)
!239 = !{null, !13, !12}
!240 = !DILocalVariable(name: "target", arg: 1, scope: !237, file: !209, line: 168, type: !13)
!241 = !DILocation(line: 168, column: 1, scope: !237)
!242 = !DILocalVariable(name: "v", arg: 2, scope: !237, file: !209, line: 168, type: !12)
!243 = !{i64 2147726492}
!244 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !209, file: !209, line: 82, type: !205, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!245 = !DILocation(line: 82, column: 1, scope: !244)
!246 = !{i64 2147720584}
!247 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !248, file: !248, line: 37, type: !205, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!248 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!249 = !DILocation(line: 40, column: 2, scope: !247)
!250 = !{i64 377753}
!251 = !DILocation(line: 41, column: 2, scope: !247)
