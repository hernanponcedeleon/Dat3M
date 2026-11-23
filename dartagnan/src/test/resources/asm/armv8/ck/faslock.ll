; ModuleID = 'benchmarks/ck/faslock.c'
source_filename = "benchmarks/ck/faslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_fas = type { i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !15
@lock = dso_local global %struct.ck_spinlock_fas zeroinitializer, align 4, !dbg !35
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/faslock.c\00", align 1, !dbg !24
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
  %10 = call i1 @ck_spinlock_fas_trylock(ptr noundef @lock), !dbg !68
  %11 = zext i1 %10 to i8, !dbg !67
  store i8 %11, ptr %4, align 1, !dbg !67
  %12 = load i8, ptr %4, align 1, !dbg !69
  %13 = trunc i8 %12 to i1, !dbg !69
  %14 = zext i1 %13 to i32, !dbg !69
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !70
  br label %16, !dbg !71

15:                                               ; preds = %1
  call void @ck_spinlock_fas_lock(ptr noundef @lock), !dbg !72
  br label %16

16:                                               ; preds = %15, %9
  %17 = load i32, ptr @x, align 4, !dbg !74
  %18 = add nsw i32 %17, 1, !dbg !74
  store i32 %18, ptr @x, align 4, !dbg !74
  %19 = load i32, ptr @y, align 4, !dbg !75
  %20 = add nsw i32 %19, 1, !dbg !75
  store i32 %20, ptr @y, align 4, !dbg !75
  call void @ck_spinlock_fas_unlock(ptr noundef @lock), !dbg !76
  ret ptr null, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_spinlock_fas_trylock(ptr noundef %0) #0 !dbg !78 {
  %2 = alloca ptr, align 8
  %3 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !82, !DIExpression(), !83)
    #dbg_declare(ptr %3, !84, !DIExpression(), !85)
  %4 = load ptr, ptr %2, align 8, !dbg !86
  %5 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %4, i32 0, i32 0, !dbg !87
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 1), !dbg !88
  %7 = icmp ne i32 %6, 0, !dbg !88
  %8 = zext i1 %7 to i8, !dbg !89
  store i8 %8, ptr %3, align 1, !dbg !89
  call void @ck_pr_fence_lock(), !dbg !90
  %9 = load i8, ptr %3, align 1, !dbg !91
  %10 = trunc i8 %9 to i1, !dbg !91
  %11 = xor i1 %10, true, !dbg !92
  ret i1 %11, !dbg !93
}

declare void @__VERIFIER_assume(i32 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_lock(ptr noundef %0) #0 !dbg !94 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !97, !DIExpression(), !98)
  br label %3, !dbg !99

3:                                                ; preds = %20, %1
  %4 = load ptr, ptr %2, align 8, !dbg !100
  %5 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %4, i32 0, i32 0, !dbg !100
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 1), !dbg !100
  %7 = icmp eq i32 %6, 1, !dbg !100
  %8 = xor i1 %7, true, !dbg !100
  %9 = xor i1 %8, true, !dbg !100
  %10 = zext i1 %9 to i32, !dbg !100
  %11 = sext i32 %10 to i64, !dbg !100
  %12 = icmp ne i64 %11, 0, !dbg !99
  br i1 %12, label %13, label %21, !dbg !99

13:                                               ; preds = %3
  br label %14, !dbg !101

14:                                               ; preds = %15, %13
  call void @ck_pr_stall(), !dbg !103
  br label %15, !dbg !105

15:                                               ; preds = %14
  %16 = load ptr, ptr %2, align 8, !dbg !106
  %17 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %16, i32 0, i32 0, !dbg !106
  %18 = call i32 @ck_pr_md_load_uint(ptr noundef %17), !dbg !106
  %19 = icmp eq i32 %18, 1, !dbg !107
  br i1 %19, label %14, label %20, !dbg !105, !llvm.loop !108

20:                                               ; preds = %15
  br label %3, !dbg !99, !llvm.loop !111

21:                                               ; preds = %3
  call void @ck_pr_fence_lock(), !dbg !113
  ret void, !dbg !114
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_unlock(ptr noundef %0) #0 !dbg !115 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !116, !DIExpression(), !117)
  call void @ck_pr_fence_unlock(), !dbg !118
  %3 = load ptr, ptr %2, align 8, !dbg !119
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !119
  call void @ck_pr_md_store_uint(ptr noundef %4, i32 noundef 0), !dbg !119
  ret void, !dbg !120
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !121 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !124, !DIExpression(), !130)
    #dbg_declare(ptr %3, !131, !DIExpression(), !132)
  call void @ck_spinlock_fas_init(ptr noundef @lock), !dbg !133
  store i32 0, ptr %3, align 4, !dbg !134
  br label %4, !dbg !136

4:                                                ; preds = %18, %0
  %5 = load i32, ptr %3, align 4, !dbg !137
  %6 = icmp slt i32 %5, 3, !dbg !139
  br i1 %6, label %7, label %21, !dbg !140

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4, !dbg !141
  %9 = sext i32 %8 to i64, !dbg !144
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !144
  %11 = load i32, ptr %3, align 4, !dbg !145
  %12 = sext i32 %11 to i64, !dbg !146
  %13 = inttoptr i64 %12 to ptr, !dbg !147
  %14 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %13) #5, !dbg !148
  %15 = icmp ne i32 %14, 0, !dbg !149
  br i1 %15, label %16, label %17, !dbg !150

16:                                               ; preds = %7
  call void @exit(i32 noundef 1) #6, !dbg !151
  unreachable, !dbg !151

17:                                               ; preds = %7
  br label %18, !dbg !153

18:                                               ; preds = %17
  %19 = load i32, ptr %3, align 4, !dbg !154
  %20 = add nsw i32 %19, 1, !dbg !154
  store i32 %20, ptr %3, align 4, !dbg !154
  br label %4, !dbg !155, !llvm.loop !156

21:                                               ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !158
  br label %22, !dbg !160

22:                                               ; preds = %34, %21
  %23 = load i32, ptr %3, align 4, !dbg !161
  %24 = icmp slt i32 %23, 3, !dbg !163
  br i1 %24, label %25, label %37, !dbg !164

25:                                               ; preds = %22
  %26 = load i32, ptr %3, align 4, !dbg !165
  %27 = sext i32 %26 to i64, !dbg !168
  %28 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %27, !dbg !168
  %29 = load i64, ptr %28, align 8, !dbg !168
  %30 = call i32 @pthread_join(i64 noundef %29, ptr noundef null), !dbg !169
  %31 = icmp ne i32 %30, 0, !dbg !170
  br i1 %31, label %32, label %33, !dbg !171

32:                                               ; preds = %25
  call void @exit(i32 noundef 1) #6, !dbg !172
  unreachable, !dbg !172

33:                                               ; preds = %25
  br label %34, !dbg !174

34:                                               ; preds = %33
  %35 = load i32, ptr %3, align 4, !dbg !175
  %36 = add nsw i32 %35, 1, !dbg !175
  store i32 %36, ptr %3, align 4, !dbg !175
  br label %22, !dbg !176, !llvm.loop !177

37:                                               ; preds = %22
  %38 = load i32, ptr @x, align 4, !dbg !179
  %39 = icmp eq i32 %38, 3, !dbg !179
  br i1 %39, label %40, label %44, !dbg !179

40:                                               ; preds = %37
  %41 = load i32, ptr @y, align 4, !dbg !179
  %42 = icmp eq i32 %41, 3, !dbg !179
  br i1 %42, label %43, label %44, !dbg !182

43:                                               ; preds = %40
  br label %45, !dbg !182

44:                                               ; preds = %40, %37
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.main) #7, !dbg !179
  unreachable, !dbg !179

45:                                               ; preds = %43
  ret i32 0, !dbg !183
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !184 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !185, !DIExpression(), !186)
  %3 = load ptr, ptr %2, align 8, !dbg !187
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !188
  store i32 0, ptr %4, align 4, !dbg !189
  call void @ck_pr_barrier(), !dbg !190
  ret void, !dbg !191
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #1

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !192 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !196, !DIExpression(), !197)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !198, !DIExpression(), !197)
    #dbg_declare(ptr %5, !199, !DIExpression(), !197)
    #dbg_declare(ptr %6, !200, !DIExpression(), !197)
  %7 = load ptr, ptr %3, align 8, !dbg !197
  %8 = load i32, ptr %4, align 4, !dbg !197
  %9 = call { i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$2]\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #5, !dbg !197, !srcloc !201
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !197
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !197
  store i32 %10, ptr %5, align 4, !dbg !197
  store i32 %11, ptr %6, align 4, !dbg !197
  %12 = load i32, ptr %5, align 4, !dbg !197
  ret i32 %12, !dbg !197
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !202 {
  call void @ck_pr_fence_strict_lock(), !dbg !206
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !207 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !209, !srcloc !210
  ret void, !dbg !209
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !211 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !212, !srcloc !213
  ret void, !dbg !214
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !215 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !220, !DIExpression(), !221)
    #dbg_declare(ptr %3, !222, !DIExpression(), !221)
  store i64 0, ptr %3, align 8, !dbg !221
  %4 = load ptr, ptr %2, align 8, !dbg !221
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #5, !dbg !221, !srcloc !223
  store i64 %5, ptr %3, align 8, !dbg !221
  %6 = load i64, ptr %3, align 8, !dbg !221
  %7 = trunc i64 %6 to i32, !dbg !221
  ret i32 %7, !dbg !221
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !224 {
  call void @ck_pr_fence_strict_unlock(), !dbg !225
  ret void, !dbg !225
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !226 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !229, !DIExpression(), !230)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !231, !DIExpression(), !230)
  %5 = load ptr, ptr %3, align 8, !dbg !230
  %6 = load ptr, ptr %3, align 8, !dbg !230
  %7 = load i32, ptr %4, align 4, !dbg !230
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #5, !dbg !230, !srcloc !232
  ret void, !dbg !230
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !233 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #5, !dbg !234, !srcloc !235
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !236 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !238, !srcloc !239
  ret void, !dbg !240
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
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 11, type: !17, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/faslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "631d1763b6f5a5e61a5ce6b886c7a8af")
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
!16 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 11, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 248, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 31)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 192, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 24)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 88, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 11)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 12, type: !37, isLocal: false, isDefinition: true)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !38, line: 42, baseType: !39)
!38 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !38, line: 39, size: 32, elements: !40)
!40 = !{!41}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !39, file: !38, line: 40, baseType: !12, size: 32)
!42 = !{i32 7, !"Dwarf Version", i32 5}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{i32 8, !"PIC Level", i32 2}
!46 = !{i32 7, !"PIE Level", i32 2}
!47 = !{i32 7, !"uwtable", i32 2}
!48 = !{i32 7, !"frame-pointer", i32 1}
!49 = !{!"Debian clang version 19.1.7 (3+b1)"}
!50 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !51, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !53)
!51 = !DISubroutineType(types: !52)
!52 = !{!8, !8}
!53 = !{}
!54 = !DILocalVariable(name: "arg", arg: 1, scope: !50, file: !3, line: 14, type: !8)
!55 = !DILocation(line: 14, column: 17, scope: !50)
!56 = !DILocalVariable(name: "tid", scope: !50, file: !3, line: 16, type: !5)
!57 = !DILocation(line: 16, column: 14, scope: !50)
!58 = !DILocation(line: 16, column: 32, scope: !50)
!59 = !DILocation(line: 16, column: 21, scope: !50)
!60 = !DILocation(line: 18, column: 9, scope: !61)
!61 = distinct !DILexicalBlock(scope: !50, file: !3, line: 18, column: 9)
!62 = !DILocation(line: 18, column: 13, scope: !61)
!63 = !DILocation(line: 18, column: 9, scope: !50)
!64 = !DILocalVariable(name: "acquired", scope: !65, file: !3, line: 20, type: !66)
!65 = distinct !DILexicalBlock(scope: !61, file: !3, line: 19, column: 5)
!66 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!67 = !DILocation(line: 20, column: 14, scope: !65)
!68 = !DILocation(line: 20, column: 25, scope: !65)
!69 = !DILocation(line: 21, column: 27, scope: !65)
!70 = !DILocation(line: 21, column: 9, scope: !65)
!71 = !DILocation(line: 22, column: 5, scope: !65)
!72 = !DILocation(line: 25, column: 9, scope: !73)
!73 = distinct !DILexicalBlock(scope: !61, file: !3, line: 24, column: 5)
!74 = !DILocation(line: 27, column: 6, scope: !50)
!75 = !DILocation(line: 28, column: 6, scope: !50)
!76 = !DILocation(line: 29, column: 5, scope: !50)
!77 = !DILocation(line: 30, column: 5, scope: !50)
!78 = distinct !DISubprogram(name: "ck_spinlock_fas_trylock", scope: !38, file: !38, line: 56, type: !79, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!79 = !DISubroutineType(types: !80)
!80 = !{!66, !81}
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!82 = !DILocalVariable(name: "lock", arg: 1, scope: !78, file: !38, line: 56, type: !81)
!83 = !DILocation(line: 56, column: 49, scope: !78)
!84 = !DILocalVariable(name: "value", scope: !78, file: !38, line: 58, type: !66)
!85 = !DILocation(line: 58, column: 7, scope: !78)
!86 = !DILocation(line: 60, column: 26, scope: !78)
!87 = !DILocation(line: 60, column: 32, scope: !78)
!88 = !DILocation(line: 60, column: 10, scope: !78)
!89 = !DILocation(line: 60, column: 8, scope: !78)
!90 = !DILocation(line: 61, column: 2, scope: !78)
!91 = !DILocation(line: 63, column: 10, scope: !78)
!92 = !DILocation(line: 63, column: 9, scope: !78)
!93 = !DILocation(line: 63, column: 2, scope: !78)
!94 = distinct !DISubprogram(name: "ck_spinlock_fas_lock", scope: !38, file: !38, line: 77, type: !95, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !81}
!97 = !DILocalVariable(name: "lock", arg: 1, scope: !94, file: !38, line: 77, type: !81)
!98 = !DILocation(line: 77, column: 46, scope: !94)
!99 = !DILocation(line: 80, column: 9, scope: !94)
!100 = !DILocation(line: 80, column: 16, scope: !94)
!101 = !DILocation(line: 81, column: 17, scope: !102)
!102 = distinct !DILexicalBlock(scope: !94, file: !38, line: 80, column: 76)
!103 = !DILocation(line: 82, column: 25, scope: !104)
!104 = distinct !DILexicalBlock(scope: !102, file: !38, line: 81, column: 20)
!105 = !DILocation(line: 83, column: 17, scope: !104)
!106 = !DILocation(line: 83, column: 26, scope: !102)
!107 = !DILocation(line: 83, column: 56, scope: !102)
!108 = distinct !{!108, !101, !109, !110}
!109 = !DILocation(line: 83, column: 63, scope: !102)
!110 = !{!"llvm.loop.mustprogress"}
!111 = distinct !{!111, !99, !112, !110}
!112 = !DILocation(line: 84, column: 9, scope: !94)
!113 = !DILocation(line: 86, column: 2, scope: !94)
!114 = !DILocation(line: 87, column: 2, scope: !94)
!115 = distinct !DISubprogram(name: "ck_spinlock_fas_unlock", scope: !38, file: !38, line: 103, type: !95, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!116 = !DILocalVariable(name: "lock", arg: 1, scope: !115, file: !38, line: 103, type: !81)
!117 = !DILocation(line: 103, column: 48, scope: !115)
!118 = !DILocation(line: 106, column: 2, scope: !115)
!119 = !DILocation(line: 107, column: 2, scope: !115)
!120 = !DILocation(line: 108, column: 2, scope: !115)
!121 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 33, type: !122, scopeLine: 34, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !53)
!122 = !DISubroutineType(types: !123)
!123 = !{!17}
!124 = !DILocalVariable(name: "threads", scope: !121, file: !3, line: 35, type: !125)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !126, size: 192, elements: !128)
!126 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !127, line: 27, baseType: !11)
!127 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!128 = !{!129}
!129 = !DISubrange(count: 3)
!130 = !DILocation(line: 35, column: 15, scope: !121)
!131 = !DILocalVariable(name: "i", scope: !121, file: !3, line: 36, type: !17)
!132 = !DILocation(line: 36, column: 9, scope: !121)
!133 = !DILocation(line: 37, column: 5, scope: !121)
!134 = !DILocation(line: 38, column: 12, scope: !135)
!135 = distinct !DILexicalBlock(scope: !121, file: !3, line: 38, column: 5)
!136 = !DILocation(line: 38, column: 10, scope: !135)
!137 = !DILocation(line: 38, column: 17, scope: !138)
!138 = distinct !DILexicalBlock(scope: !135, file: !3, line: 38, column: 5)
!139 = !DILocation(line: 38, column: 19, scope: !138)
!140 = !DILocation(line: 38, column: 5, scope: !135)
!141 = !DILocation(line: 40, column: 37, scope: !142)
!142 = distinct !DILexicalBlock(scope: !143, file: !3, line: 40, column: 13)
!143 = distinct !DILexicalBlock(scope: !138, file: !3, line: 39, column: 5)
!144 = !DILocation(line: 40, column: 29, scope: !142)
!145 = !DILocation(line: 40, column: 68, scope: !142)
!146 = !DILocation(line: 40, column: 60, scope: !142)
!147 = !DILocation(line: 40, column: 52, scope: !142)
!148 = !DILocation(line: 40, column: 13, scope: !142)
!149 = !DILocation(line: 40, column: 71, scope: !142)
!150 = !DILocation(line: 40, column: 13, scope: !143)
!151 = !DILocation(line: 42, column: 13, scope: !152)
!152 = distinct !DILexicalBlock(scope: !142, file: !3, line: 41, column: 9)
!153 = !DILocation(line: 44, column: 5, scope: !143)
!154 = !DILocation(line: 38, column: 32, scope: !138)
!155 = !DILocation(line: 38, column: 5, scope: !138)
!156 = distinct !{!156, !140, !157, !110}
!157 = !DILocation(line: 44, column: 5, scope: !135)
!158 = !DILocation(line: 45, column: 12, scope: !159)
!159 = distinct !DILexicalBlock(scope: !121, file: !3, line: 45, column: 5)
!160 = !DILocation(line: 45, column: 10, scope: !159)
!161 = !DILocation(line: 45, column: 17, scope: !162)
!162 = distinct !DILexicalBlock(scope: !159, file: !3, line: 45, column: 5)
!163 = !DILocation(line: 45, column: 19, scope: !162)
!164 = !DILocation(line: 45, column: 5, scope: !159)
!165 = !DILocation(line: 47, column: 34, scope: !166)
!166 = distinct !DILexicalBlock(scope: !167, file: !3, line: 47, column: 13)
!167 = distinct !DILexicalBlock(scope: !162, file: !3, line: 46, column: 5)
!168 = !DILocation(line: 47, column: 26, scope: !166)
!169 = !DILocation(line: 47, column: 13, scope: !166)
!170 = !DILocation(line: 47, column: 44, scope: !166)
!171 = !DILocation(line: 47, column: 13, scope: !167)
!172 = !DILocation(line: 49, column: 13, scope: !173)
!173 = distinct !DILexicalBlock(scope: !166, file: !3, line: 48, column: 9)
!174 = !DILocation(line: 51, column: 5, scope: !167)
!175 = !DILocation(line: 45, column: 32, scope: !162)
!176 = !DILocation(line: 45, column: 5, scope: !162)
!177 = distinct !{!177, !164, !178, !110}
!178 = !DILocation(line: 51, column: 5, scope: !159)
!179 = !DILocation(line: 52, column: 5, scope: !180)
!180 = distinct !DILexicalBlock(scope: !181, file: !3, line: 52, column: 5)
!181 = distinct !DILexicalBlock(scope: !121, file: !3, line: 52, column: 5)
!182 = !DILocation(line: 52, column: 5, scope: !181)
!183 = !DILocation(line: 53, column: 5, scope: !121)
!184 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !38, file: !38, line: 47, type: !95, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!185 = !DILocalVariable(name: "lock", arg: 1, scope: !184, file: !38, line: 47, type: !81)
!186 = !DILocation(line: 47, column: 46, scope: !184)
!187 = !DILocation(line: 50, column: 2, scope: !184)
!188 = !DILocation(line: 50, column: 8, scope: !184)
!189 = !DILocation(line: 50, column: 14, scope: !184)
!190 = !DILocation(line: 51, column: 2, scope: !184)
!191 = !DILocation(line: 52, column: 2, scope: !184)
!192 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !193, file: !193, line: 185, type: !194, scopeLine: 185, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!193 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!194 = !DISubroutineType(types: !195)
!195 = !{!12, !13, !12}
!196 = !DILocalVariable(name: "target", arg: 1, scope: !192, file: !193, line: 185, type: !13)
!197 = !DILocation(line: 185, column: 1, scope: !192)
!198 = !DILocalVariable(name: "v", arg: 2, scope: !192, file: !193, line: 185, type: !12)
!199 = !DILocalVariable(name: "previous", scope: !192, file: !193, line: 185, type: !12)
!200 = !DILocalVariable(name: "tmp", scope: !192, file: !193, line: 185, type: !12)
!201 = !{i64 2147767771, i64 2147767884, i64 2147767955}
!202 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !203, file: !203, line: 122, type: !204, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!203 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!204 = !DISubroutineType(types: !205)
!205 = !{null}
!206 = !DILocation(line: 122, column: 1, scope: !202)
!207 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !208, file: !208, line: 81, type: !204, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!208 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!209 = !DILocation(line: 81, column: 1, scope: !207)
!210 = !{i64 2147720120}
!211 = distinct !DISubprogram(name: "ck_pr_stall", scope: !208, file: !208, line: 50, type: !204, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!212 = !DILocation(line: 53, column: 2, scope: !211)
!213 = !{i64 223820}
!214 = !DILocation(line: 54, column: 2, scope: !211)
!215 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !208, file: !208, line: 123, type: !216, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!216 = !DISubroutineType(types: !217)
!217 = !{!12, !218}
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !219, size: 64)
!219 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!220 = !DILocalVariable(name: "target", arg: 1, scope: !215, file: !208, line: 123, type: !218)
!221 = !DILocation(line: 123, column: 1, scope: !215)
!222 = !DILocalVariable(name: "r", scope: !215, file: !208, line: 123, type: !7)
!223 = !{i64 2147722598}
!224 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !203, file: !203, line: 123, type: !204, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!225 = !DILocation(line: 123, column: 1, scope: !224)
!226 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !208, file: !208, line: 168, type: !227, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !53)
!227 = !DISubroutineType(types: !228)
!228 = !{null, !13, !12}
!229 = !DILocalVariable(name: "target", arg: 1, scope: !226, file: !208, line: 168, type: !13)
!230 = !DILocation(line: 168, column: 1, scope: !226)
!231 = !DILocalVariable(name: "v", arg: 2, scope: !226, file: !208, line: 168, type: !12)
!232 = !{i64 2147726285}
!233 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !208, file: !208, line: 82, type: !204, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!234 = !DILocation(line: 82, column: 1, scope: !233)
!235 = !{i64 2147720377}
!236 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !237, file: !237, line: 37, type: !204, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!237 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!238 = !DILocation(line: 40, column: 2, scope: !236)
!239 = !{i64 377546}
!240 = !DILocation(line: 41, column: 2, scope: !236)
