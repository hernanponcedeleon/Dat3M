; ModuleID = 'benchmarks/ck/faslock.c'
source_filename = "benchmarks/ck/faslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.ck_spinlock_fas = type { i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !13
@lock = dso_local global %struct.ck_spinlock_fas zeroinitializer, align 4, !dbg !32
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !15
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/faslock.c\00", align 1, !dbg !21
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !26

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !47 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i8, align 1
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !51, !DIExpression(), !52)
    #dbg_declare(ptr %3, !53, !DIExpression(), !54)
  %5 = load ptr, ptr %2, align 4, !dbg !55
  %6 = ptrtoint ptr %5 to i32, !dbg !56
  store i32 %6, ptr %3, align 4, !dbg !54
  %7 = load i32, ptr %3, align 4, !dbg !57
  %8 = icmp eq i32 %7, 2, !dbg !59
  br i1 %8, label %9, label %15, !dbg !60

9:                                                ; preds = %1
    #dbg_declare(ptr %4, !61, !DIExpression(), !64)
  %10 = call zeroext i1 @ck_spinlock_fas_trylock(ptr noundef @lock), !dbg !65
  %11 = zext i1 %10 to i8, !dbg !64
  store i8 %11, ptr %4, align 1, !dbg !64
  %12 = load i8, ptr %4, align 1, !dbg !66
  %13 = trunc i8 %12 to i1, !dbg !66
  %14 = zext i1 %13 to i32, !dbg !66
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !67
  br label %16, !dbg !68

15:                                               ; preds = %1
  call void @ck_spinlock_fas_lock(ptr noundef @lock), !dbg !69
  br label %16

16:                                               ; preds = %15, %9
  %17 = load i32, ptr @x, align 4, !dbg !71
  %18 = add nsw i32 %17, 1, !dbg !71
  store i32 %18, ptr @x, align 4, !dbg !71
  %19 = load i32, ptr @y, align 4, !dbg !72
  %20 = add nsw i32 %19, 1, !dbg !72
  store i32 %20, ptr @y, align 4, !dbg !72
  call void @ck_spinlock_fas_unlock(ptr noundef @lock), !dbg !73
  ret ptr null, !dbg !74
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @ck_spinlock_fas_trylock(ptr noundef %0) #0 !dbg !75 {
  %2 = alloca ptr, align 4
  %3 = alloca i8, align 1
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !79, !DIExpression(), !80)
    #dbg_declare(ptr %3, !81, !DIExpression(), !82)
  %4 = load ptr, ptr %2, align 4, !dbg !83
  %5 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %4, i32 0, i32 0, !dbg !84
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 1), !dbg !85
  %7 = icmp ne i32 %6, 0, !dbg !85
  %8 = zext i1 %7 to i8, !dbg !86
  store i8 %8, ptr %3, align 1, !dbg !86
  call void @ck_pr_fence_lock(), !dbg !87
  %9 = load i8, ptr %3, align 1, !dbg !88
  %10 = trunc i8 %9 to i1, !dbg !88
  %11 = xor i1 %10, true, !dbg !89
  ret i1 %11, !dbg !90
}

declare void @__VERIFIER_assume(i32 noundef) #1

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_fas_lock(ptr noundef %0) #0 !dbg !91 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !94, !DIExpression(), !95)
  br label %3, !dbg !96

3:                                                ; preds = %17, %1
  %4 = load ptr, ptr %2, align 4, !dbg !97
  %5 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %4, i32 0, i32 0, !dbg !97
  %6 = call i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef 1), !dbg !97
  %7 = icmp eq i32 %6, 1, !dbg !97
  %8 = xor i1 %7, true, !dbg !97
  %9 = xor i1 %8, true, !dbg !97
  br i1 %9, label %10, label %18, !dbg !96

10:                                               ; preds = %3
  br label %11, !dbg !98

11:                                               ; preds = %12, %10
  call void @ck_pr_stall(), !dbg !100
  br label %12, !dbg !102

12:                                               ; preds = %11
  %13 = load ptr, ptr %2, align 4, !dbg !103
  %14 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %13, i32 0, i32 0, !dbg !103
  %15 = call i32 @ck_pr_md_load_uint(ptr noundef %14), !dbg !103
  %16 = icmp eq i32 %15, 1, !dbg !104
  br i1 %16, label %11, label %17, !dbg !102, !llvm.loop !105

17:                                               ; preds = %12
  br label %3, !dbg !96, !llvm.loop !108

18:                                               ; preds = %3
  call void @ck_pr_fence_lock(), !dbg !110
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_fas_unlock(ptr noundef %0) #0 !dbg !112 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !113, !DIExpression(), !114)
  call void @ck_pr_fence_unlock(), !dbg !115
  %3 = load ptr, ptr %2, align 4, !dbg !116
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !116
  call void @ck_pr_md_store_uint(ptr noundef %4, i32 noundef 0), !dbg !116
  ret void, !dbg !117
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !118 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !121, !DIExpression(), !128)
    #dbg_declare(ptr %3, !129, !DIExpression(), !130)
  call void @ck_spinlock_fas_init(ptr noundef @lock), !dbg !131
  store i32 0, ptr %3, align 4, !dbg !132
  br label %4, !dbg !134

4:                                                ; preds = %16, %0
  %5 = load i32, ptr %3, align 4, !dbg !135
  %6 = icmp slt i32 %5, 3, !dbg !137
  br i1 %6, label %7, label %19, !dbg !138

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4, !dbg !139
  %9 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %8, !dbg !142
  %10 = load i32, ptr %3, align 4, !dbg !143
  %11 = inttoptr i32 %10 to ptr, !dbg !144
  %12 = call i32 @pthread_create(ptr noundef %9, ptr noundef null, ptr noundef @run, ptr noundef %11) #5, !dbg !145
  %13 = icmp ne i32 %12, 0, !dbg !146
  br i1 %13, label %14, label %15, !dbg !147

14:                                               ; preds = %7
  call void @exit(i32 noundef 1) #6, !dbg !148
  unreachable, !dbg !148

15:                                               ; preds = %7
  br label %16, !dbg !150

16:                                               ; preds = %15
  %17 = load i32, ptr %3, align 4, !dbg !151
  %18 = add nsw i32 %17, 1, !dbg !151
  store i32 %18, ptr %3, align 4, !dbg !151
  br label %4, !dbg !152, !llvm.loop !153

19:                                               ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !155
  br label %20, !dbg !157

20:                                               ; preds = %31, %19
  %21 = load i32, ptr %3, align 4, !dbg !158
  %22 = icmp slt i32 %21, 3, !dbg !160
  br i1 %22, label %23, label %34, !dbg !161

23:                                               ; preds = %20
  %24 = load i32, ptr %3, align 4, !dbg !162
  %25 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %24, !dbg !165
  %26 = load i32, ptr %25, align 4, !dbg !165
  %27 = call i32 @pthread_join(i32 noundef %26, ptr noundef null), !dbg !166
  %28 = icmp ne i32 %27, 0, !dbg !167
  br i1 %28, label %29, label %30, !dbg !168

29:                                               ; preds = %23
  call void @exit(i32 noundef 1) #6, !dbg !169
  unreachable, !dbg !169

30:                                               ; preds = %23
  br label %31, !dbg !171

31:                                               ; preds = %30
  %32 = load i32, ptr %3, align 4, !dbg !172
  %33 = add nsw i32 %32, 1, !dbg !172
  store i32 %33, ptr %3, align 4, !dbg !172
  br label %20, !dbg !173, !llvm.loop !174

34:                                               ; preds = %20
  %35 = load i32, ptr @x, align 4, !dbg !176
  %36 = icmp eq i32 %35, 3, !dbg !176
  br i1 %36, label %37, label %41, !dbg !176

37:                                               ; preds = %34
  %38 = load i32, ptr @y, align 4, !dbg !176
  %39 = icmp eq i32 %38, 3, !dbg !176
  br i1 %39, label %40, label %41, !dbg !179

40:                                               ; preds = %37
  br label %42, !dbg !179

41:                                               ; preds = %37, %34
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.main) #7, !dbg !176
  unreachable, !dbg !176

42:                                               ; preds = %40
  ret i32 0, !dbg !180
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_fas_init(ptr noundef %0) #0 !dbg !181 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !182, !DIExpression(), !183)
  %3 = load ptr, ptr %2, align 4, !dbg !184
  %4 = getelementptr inbounds %struct.ck_spinlock_fas, ptr %3, i32 0, i32 0, !dbg !185
  store i32 0, ptr %4, align 4, !dbg !186
  call void @ck_pr_barrier(), !dbg !187
  ret void, !dbg !188
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i32 noundef, ptr noundef) #1

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !189 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !194, !DIExpression(), !195)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !196, !DIExpression(), !195)
    #dbg_declare(ptr %5, !197, !DIExpression(), !195)
  store i32 0, ptr %5, align 4, !dbg !195
    #dbg_declare(ptr %6, !198, !DIExpression(), !195)
  store i32 0, ptr %6, align 4, !dbg !195
  %7 = load i32, ptr %5, align 4, !dbg !195
  %8 = load i32, ptr %6, align 4, !dbg !195
  %9 = load ptr, ptr %3, align 4, !dbg !195
  %10 = load i32, ptr %4, align 4, !dbg !195
  %11 = call { i32, i32 } asm sideeffect "1:ldrex $0, [$2];strex $1, $3, [$2];cmp $1, #0;bne 1b;", "=&r,=&r,r,r,0,1,~{memory},~{cc}"(ptr %9, i32 %10, i32 %7, i32 %8) #5, !dbg !195, !srcloc !199
  %12 = extractvalue { i32, i32 } %11, 0, !dbg !195
  %13 = extractvalue { i32, i32 } %11, 1, !dbg !195
  store i32 %12, ptr %5, align 4, !dbg !195
  store i32 %13, ptr %6, align 4, !dbg !195
  %14 = load i32, ptr %5, align 4, !dbg !195
  ret i32 %14, !dbg !195
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_lock() #0 !dbg !200 {
  call void @ck_pr_fence_strict_lock(), !dbg !204
  ret void, !dbg !204
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_lock() #0 !dbg !205 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #5, !dbg !206, !srcloc !207
  ret void, !dbg !206
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_stall() #0 !dbg !208 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !209, !srcloc !210
  ret void, !dbg !211
}

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !212 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
    #dbg_declare(ptr %3, !219, !DIExpression(), !218)
  store i32 0, ptr %3, align 4, !dbg !218
  %4 = load ptr, ptr %2, align 4, !dbg !218
  %5 = call i32 asm sideeffect "ldr $0, [$1];", "=r,r,~{memory}"(ptr %4) #5, !dbg !218, !srcloc !221
  store i32 %5, ptr %3, align 4, !dbg !218
  %6 = load i32, ptr %3, align 4, !dbg !218
  ret i32 %6, !dbg !218
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_unlock() #0 !dbg !222 {
  call void @ck_pr_fence_strict_unlock(), !dbg !223
  ret void, !dbg !223
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !224 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !227, !DIExpression(), !228)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !229, !DIExpression(), !228)
  %5 = load ptr, ptr %3, align 4, !dbg !228
  %6 = load i32, ptr %4, align 4, !dbg !228
  call void asm sideeffect "str $1, [$0]", "r,r,~{memory}"(ptr %5, i32 %6) #5, !dbg !228, !srcloc !230
  ret void, !dbg !228
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !231 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #5, !dbg !232, !srcloc !233
  ret void, !dbg !232
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_barrier() #0 !dbg !234 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !236, !srcloc !237
  ret void, !dbg !238
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { nounwind }
attributes #6 = { noreturn nounwind }
attributes #7 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!39, !40, !41, !42, !43, !44, !45}
!llvm.ident = !{!46}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 11, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/faslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "631d1763b6f5a5e61a5ce6b886c7a8af")
!4 = !{!5, !8, !9, !11}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 82, baseType: !7)
!6 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !{!0, !13, !15, !21, !26, !32}
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 11, type: !7, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !17, isLocal: true, isDefinition: true)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 248, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!19 = !{!20}
!20 = !DISubrange(count: 31)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 192, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 24)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 52, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 88, elements: !30)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!30 = !{!31}
!31 = !DISubrange(count: 11)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 12, type: !34, isLocal: false, isDefinition: true)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_fas_t", file: !35, line: 42, baseType: !36)
!35 = !DIFile(filename: "ck/include/spinlock/fas.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "999805093e3ea65ae15690fa7c76e04b")
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_fas", file: !35, line: 39, size: 32, elements: !37)
!37 = !{!38}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !36, file: !35, line: 40, baseType: !11, size: 32)
!39 = !{i32 7, !"Dwarf Version", i32 5}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = !{i32 1, !"wchar_size", i32 4}
!42 = !{i32 1, !"min_enum_size", i32 4}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"PIE Level", i32 2}
!45 = !{i32 7, !"frame-pointer", i32 2}
!46 = !{!"Debian clang version 19.1.7 (3+b1)"}
!47 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !48, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !50)
!48 = !DISubroutineType(types: !49)
!49 = !{!8, !8}
!50 = !{}
!51 = !DILocalVariable(name: "arg", arg: 1, scope: !47, file: !3, line: 14, type: !8)
!52 = !DILocation(line: 14, column: 17, scope: !47)
!53 = !DILocalVariable(name: "tid", scope: !47, file: !3, line: 16, type: !5)
!54 = !DILocation(line: 16, column: 14, scope: !47)
!55 = !DILocation(line: 16, column: 32, scope: !47)
!56 = !DILocation(line: 16, column: 21, scope: !47)
!57 = !DILocation(line: 18, column: 9, scope: !58)
!58 = distinct !DILexicalBlock(scope: !47, file: !3, line: 18, column: 9)
!59 = !DILocation(line: 18, column: 13, scope: !58)
!60 = !DILocation(line: 18, column: 9, scope: !47)
!61 = !DILocalVariable(name: "acquired", scope: !62, file: !3, line: 20, type: !63)
!62 = distinct !DILexicalBlock(scope: !58, file: !3, line: 19, column: 5)
!63 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!64 = !DILocation(line: 20, column: 14, scope: !62)
!65 = !DILocation(line: 20, column: 25, scope: !62)
!66 = !DILocation(line: 21, column: 27, scope: !62)
!67 = !DILocation(line: 21, column: 9, scope: !62)
!68 = !DILocation(line: 22, column: 5, scope: !62)
!69 = !DILocation(line: 25, column: 9, scope: !70)
!70 = distinct !DILexicalBlock(scope: !58, file: !3, line: 24, column: 5)
!71 = !DILocation(line: 27, column: 6, scope: !47)
!72 = !DILocation(line: 28, column: 6, scope: !47)
!73 = !DILocation(line: 29, column: 5, scope: !47)
!74 = !DILocation(line: 30, column: 5, scope: !47)
!75 = distinct !DISubprogram(name: "ck_spinlock_fas_trylock", scope: !35, file: !35, line: 56, type: !76, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!76 = !DISubroutineType(types: !77)
!77 = !{!63, !78}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!79 = !DILocalVariable(name: "lock", arg: 1, scope: !75, file: !35, line: 56, type: !78)
!80 = !DILocation(line: 56, column: 49, scope: !75)
!81 = !DILocalVariable(name: "value", scope: !75, file: !35, line: 58, type: !63)
!82 = !DILocation(line: 58, column: 7, scope: !75)
!83 = !DILocation(line: 60, column: 26, scope: !75)
!84 = !DILocation(line: 60, column: 32, scope: !75)
!85 = !DILocation(line: 60, column: 10, scope: !75)
!86 = !DILocation(line: 60, column: 8, scope: !75)
!87 = !DILocation(line: 61, column: 2, scope: !75)
!88 = !DILocation(line: 63, column: 10, scope: !75)
!89 = !DILocation(line: 63, column: 9, scope: !75)
!90 = !DILocation(line: 63, column: 2, scope: !75)
!91 = distinct !DISubprogram(name: "ck_spinlock_fas_lock", scope: !35, file: !35, line: 77, type: !92, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!92 = !DISubroutineType(types: !93)
!93 = !{null, !78}
!94 = !DILocalVariable(name: "lock", arg: 1, scope: !91, file: !35, line: 77, type: !78)
!95 = !DILocation(line: 77, column: 46, scope: !91)
!96 = !DILocation(line: 80, column: 9, scope: !91)
!97 = !DILocation(line: 80, column: 16, scope: !91)
!98 = !DILocation(line: 81, column: 17, scope: !99)
!99 = distinct !DILexicalBlock(scope: !91, file: !35, line: 80, column: 76)
!100 = !DILocation(line: 82, column: 25, scope: !101)
!101 = distinct !DILexicalBlock(scope: !99, file: !35, line: 81, column: 20)
!102 = !DILocation(line: 83, column: 17, scope: !101)
!103 = !DILocation(line: 83, column: 26, scope: !99)
!104 = !DILocation(line: 83, column: 56, scope: !99)
!105 = distinct !{!105, !98, !106, !107}
!106 = !DILocation(line: 83, column: 63, scope: !99)
!107 = !{!"llvm.loop.mustprogress"}
!108 = distinct !{!108, !96, !109, !107}
!109 = !DILocation(line: 84, column: 9, scope: !91)
!110 = !DILocation(line: 86, column: 2, scope: !91)
!111 = !DILocation(line: 87, column: 2, scope: !91)
!112 = distinct !DISubprogram(name: "ck_spinlock_fas_unlock", scope: !35, file: !35, line: 103, type: !92, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!113 = !DILocalVariable(name: "lock", arg: 1, scope: !112, file: !35, line: 103, type: !78)
!114 = !DILocation(line: 103, column: 48, scope: !112)
!115 = !DILocation(line: 106, column: 2, scope: !112)
!116 = !DILocation(line: 107, column: 2, scope: !112)
!117 = !DILocation(line: 108, column: 2, scope: !112)
!118 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 33, type: !119, scopeLine: 34, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !50)
!119 = !DISubroutineType(types: !120)
!120 = !{!7}
!121 = !DILocalVariable(name: "threads", scope: !118, file: !3, line: 35, type: !122)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 96, elements: !126)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !124, line: 27, baseType: !125)
!124 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!125 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!126 = !{!127}
!127 = !DISubrange(count: 3)
!128 = !DILocation(line: 35, column: 15, scope: !118)
!129 = !DILocalVariable(name: "i", scope: !118, file: !3, line: 36, type: !7)
!130 = !DILocation(line: 36, column: 9, scope: !118)
!131 = !DILocation(line: 37, column: 5, scope: !118)
!132 = !DILocation(line: 38, column: 12, scope: !133)
!133 = distinct !DILexicalBlock(scope: !118, file: !3, line: 38, column: 5)
!134 = !DILocation(line: 38, column: 10, scope: !133)
!135 = !DILocation(line: 38, column: 17, scope: !136)
!136 = distinct !DILexicalBlock(scope: !133, file: !3, line: 38, column: 5)
!137 = !DILocation(line: 38, column: 19, scope: !136)
!138 = !DILocation(line: 38, column: 5, scope: !133)
!139 = !DILocation(line: 40, column: 37, scope: !140)
!140 = distinct !DILexicalBlock(scope: !141, file: !3, line: 40, column: 13)
!141 = distinct !DILexicalBlock(scope: !136, file: !3, line: 39, column: 5)
!142 = !DILocation(line: 40, column: 29, scope: !140)
!143 = !DILocation(line: 40, column: 68, scope: !140)
!144 = !DILocation(line: 40, column: 52, scope: !140)
!145 = !DILocation(line: 40, column: 13, scope: !140)
!146 = !DILocation(line: 40, column: 71, scope: !140)
!147 = !DILocation(line: 40, column: 13, scope: !141)
!148 = !DILocation(line: 42, column: 13, scope: !149)
!149 = distinct !DILexicalBlock(scope: !140, file: !3, line: 41, column: 9)
!150 = !DILocation(line: 44, column: 5, scope: !141)
!151 = !DILocation(line: 38, column: 32, scope: !136)
!152 = !DILocation(line: 38, column: 5, scope: !136)
!153 = distinct !{!153, !138, !154, !107}
!154 = !DILocation(line: 44, column: 5, scope: !133)
!155 = !DILocation(line: 45, column: 12, scope: !156)
!156 = distinct !DILexicalBlock(scope: !118, file: !3, line: 45, column: 5)
!157 = !DILocation(line: 45, column: 10, scope: !156)
!158 = !DILocation(line: 45, column: 17, scope: !159)
!159 = distinct !DILexicalBlock(scope: !156, file: !3, line: 45, column: 5)
!160 = !DILocation(line: 45, column: 19, scope: !159)
!161 = !DILocation(line: 45, column: 5, scope: !156)
!162 = !DILocation(line: 47, column: 34, scope: !163)
!163 = distinct !DILexicalBlock(scope: !164, file: !3, line: 47, column: 13)
!164 = distinct !DILexicalBlock(scope: !159, file: !3, line: 46, column: 5)
!165 = !DILocation(line: 47, column: 26, scope: !163)
!166 = !DILocation(line: 47, column: 13, scope: !163)
!167 = !DILocation(line: 47, column: 44, scope: !163)
!168 = !DILocation(line: 47, column: 13, scope: !164)
!169 = !DILocation(line: 49, column: 13, scope: !170)
!170 = distinct !DILexicalBlock(scope: !163, file: !3, line: 48, column: 9)
!171 = !DILocation(line: 51, column: 5, scope: !164)
!172 = !DILocation(line: 45, column: 32, scope: !159)
!173 = !DILocation(line: 45, column: 5, scope: !159)
!174 = distinct !{!174, !161, !175, !107}
!175 = !DILocation(line: 51, column: 5, scope: !156)
!176 = !DILocation(line: 52, column: 5, scope: !177)
!177 = distinct !DILexicalBlock(scope: !178, file: !3, line: 52, column: 5)
!178 = distinct !DILexicalBlock(scope: !118, file: !3, line: 52, column: 5)
!179 = !DILocation(line: 52, column: 5, scope: !178)
!180 = !DILocation(line: 53, column: 5, scope: !118)
!181 = distinct !DISubprogram(name: "ck_spinlock_fas_init", scope: !35, file: !35, line: 47, type: !92, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!182 = !DILocalVariable(name: "lock", arg: 1, scope: !181, file: !35, line: 47, type: !78)
!183 = !DILocation(line: 47, column: 46, scope: !181)
!184 = !DILocation(line: 50, column: 2, scope: !181)
!185 = !DILocation(line: 50, column: 8, scope: !181)
!186 = !DILocation(line: 50, column: 14, scope: !181)
!187 = !DILocation(line: 51, column: 2, scope: !181)
!188 = !DILocation(line: 52, column: 2, scope: !181)
!189 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !190, file: !190, line: 417, type: !191, scopeLine: 417, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!190 = !DIFile(filename: "ck/include/gcc/arm/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f3f9fb174933d4f9d5af6678feea8d14")
!191 = !DISubroutineType(types: !192)
!192 = !{!11, !193, !11}
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!194 = !DILocalVariable(name: "target", arg: 1, scope: !189, file: !190, line: 417, type: !193)
!195 = !DILocation(line: 417, column: 1, scope: !189)
!196 = !DILocalVariable(name: "v", arg: 2, scope: !189, file: !190, line: 417, type: !11)
!197 = !DILocalVariable(name: "previous", scope: !189, file: !190, line: 417, type: !11)
!198 = !DILocalVariable(name: "tmp", scope: !189, file: !190, line: 417, type: !11)
!199 = !{i64 2147750146}
!200 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !201, file: !201, line: 122, type: !202, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!201 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!202 = !DISubroutineType(types: !203)
!203 = !{null}
!204 = !DILocation(line: 122, column: 1, scope: !200)
!205 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !190, file: !190, line: 98, type: !202, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!206 = !DILocation(line: 98, column: 1, scope: !205)
!207 = !{i64 2147727620}
!208 = distinct !DISubprogram(name: "ck_pr_stall", scope: !190, file: !190, line: 50, type: !202, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!209 = !DILocation(line: 53, column: 2, scope: !208)
!210 = !{i64 222658}
!211 = !DILocation(line: 54, column: 2, scope: !208)
!212 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !190, file: !190, line: 127, type: !213, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!213 = !DISubroutineType(types: !214)
!214 = !{!11, !215}
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 32)
!216 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!217 = !DILocalVariable(name: "target", arg: 1, scope: !212, file: !190, line: 127, type: !215)
!218 = !DILocation(line: 127, column: 1, scope: !212)
!219 = !DILocalVariable(name: "r", scope: !212, file: !190, line: 127, type: !220)
!220 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!221 = !{i64 2147729754}
!222 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !201, file: !201, line: 123, type: !202, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!223 = !DILocation(line: 123, column: 1, scope: !222)
!224 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !190, file: !190, line: 176, type: !225, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !50)
!225 = !DISubroutineType(types: !226)
!226 = !{null, !193, !11}
!227 = !DILocalVariable(name: "target", arg: 1, scope: !224, file: !190, line: 176, type: !193)
!228 = !DILocation(line: 176, column: 1, scope: !224)
!229 = !DILocalVariable(name: "v", arg: 2, scope: !224, file: !190, line: 176, type: !11)
!230 = !{i64 2147733277}
!231 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !190, file: !190, line: 99, type: !202, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!232 = !DILocation(line: 99, column: 1, scope: !231)
!233 = !{i64 2147727869}
!234 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !235, file: !235, line: 37, type: !202, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!235 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!236 = !DILocation(line: 40, column: 2, scope: !234)
!237 = !{i64 322265}
!238 = !DILocation(line: 41, column: 2, scope: !234)
