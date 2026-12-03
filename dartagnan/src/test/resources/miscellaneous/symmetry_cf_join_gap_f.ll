; ModuleID = 'benchmarks/miscellaneous/symmetry_cf_join_gap_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_cf_join_gap_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !7
@z = global i32 0, align 4, !dbg !13
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !15
@.str = private unnamed_addr constant [25 x i8] c"symmetry_cf_join_gap_f.c\00", align 1, !dbg !22
@.str.1 = private unnamed_addr constant [30 x i8] c"!(a == 1 && c == 1 && b == 0)\00", align 1, !dbg !27

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !39 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !43, !DIExpression(), !44)
  %3 = call i32 @__VERIFIER_nondet_int(), !dbg !45
  %4 = icmp ne i32 %3, 0, !dbg !45
  br i1 %4, label %5, label %6, !dbg !45

5:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !47
  br label %7, !dbg !49

6:                                                ; preds = %1
  store atomic i32 1, ptr @z seq_cst, align 4, !dbg !50
  store atomic i32 1, ptr @y seq_cst, align 4, !dbg !52
  br label %7

7:                                                ; preds = %6, %5
  ret ptr null, !dbg !53
}

declare i32 @__VERIFIER_nondet_int() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !54 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !57, !DIExpression(), !81)
    #dbg_declare(ptr %3, !82, !DIExpression(), !83)
  %7 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !84
  %8 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !85
  %9 = load ptr, ptr %2, align 8, !dbg !86
  %10 = call i32 @"\01_pthread_join"(ptr noundef %9, ptr noundef null), !dbg !87
    #dbg_declare(ptr %4, !88, !DIExpression(), !89)
  %11 = load atomic i32, ptr @x seq_cst, align 4, !dbg !90
  store i32 %11, ptr %4, align 4, !dbg !89
    #dbg_declare(ptr %5, !91, !DIExpression(), !92)
  %12 = load atomic i32, ptr @z seq_cst, align 4, !dbg !93
  store i32 %12, ptr %5, align 4, !dbg !92
    #dbg_declare(ptr %6, !94, !DIExpression(), !95)
  %13 = load atomic i32, ptr @y seq_cst, align 4, !dbg !96
  store i32 %13, ptr %6, align 4, !dbg !95
  %14 = load ptr, ptr %3, align 8, !dbg !97
  %15 = call i32 @"\01_pthread_join"(ptr noundef %14, ptr noundef null), !dbg !98
  %16 = load i32, ptr %4, align 4, !dbg !99
  %17 = icmp eq i32 %16, 1, !dbg !100
  br i1 %17, label %18, label %24, !dbg !101

18:                                               ; preds = %0
  %19 = load i32, ptr %5, align 4, !dbg !102
  %20 = icmp eq i32 %19, 1, !dbg !103
  br i1 %20, label %21, label %24, !dbg !104

21:                                               ; preds = %18
  %22 = load i32, ptr %6, align 4, !dbg !105
  %23 = icmp eq i32 %22, 0, !dbg !106
  br label %24

24:                                               ; preds = %21, %18, %0
  %25 = phi i1 [ false, %18 ], [ false, %0 ], [ %23, %21 ], !dbg !107
  %26 = xor i1 %25, true, !dbg !108
  %27 = xor i1 %26, true, !dbg !109
  %28 = zext i1 %27 to i32, !dbg !109
  %29 = sext i32 %28 to i64, !dbg !109
  %30 = icmp ne i64 %29, 0, !dbg !109
  br i1 %30, label %31, label %33, !dbg !109

31:                                               ; preds = %24
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 38, ptr noundef @.str.1) #3, !dbg !109
  unreachable, !dbg !109

32:                                               ; No predecessors!
  br label %34, !dbg !109

33:                                               ; preds = %24
  br label %34, !dbg !109

34:                                               ; preds = %33, %32
  ret i32 0, !dbg !110
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!32, !33, !34, !35, !36, !37}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!38}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 16, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_cf_join_gap_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "61b5842063e8eda7a8b427c34c2e6dc1")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!0, !7, !13, !15, !22, !27}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 16, type: !9, isLocal: false, isDefinition: true)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !10, line: 104, baseType: !11)
!10 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!11 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !12)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "z", scope: !2, file: !3, line: 16, type: !9, isLocal: false, isDefinition: true)
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !17, isLocal: true, isDefinition: true)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 40, elements: !20)
!18 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !{!21}
!21 = !DISubrange(count: 5)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 200, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 25)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !3, line: 38, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 240, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 30)
!32 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!33 = !{i32 7, !"Dwarf Version", i32 5}
!34 = !{i32 2, !"Debug Info Version", i32 3}
!35 = !{i32 8, !"PIC Level", i32 2}
!36 = !{i32 7, !"uwtable", i32 1}
!37 = !{i32 7, !"frame-pointer", i32 4}
!38 = !{!"Homebrew clang version 23.1.0"}
!39 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 18, type: !40, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !42)
!40 = !DISubroutineType(types: !41)
!41 = !{!5, !5}
!42 = !{}
!43 = !DILocalVariable(name: "arg", arg: 1, scope: !39, file: !3, line: 18, type: !5)
!44 = !DILocation(line: 18, column: 20, scope: !39)
!45 = !DILocation(line: 20, column: 9, scope: !46)
!46 = distinct !DILexicalBlock(scope: !39, file: !3, line: 20, column: 9)
!47 = !DILocation(line: 21, column: 11, scope: !48)
!48 = distinct !DILexicalBlock(scope: !46, file: !3, line: 20, column: 34)
!49 = !DILocation(line: 22, column: 5, scope: !48)
!50 = !DILocation(line: 23, column: 11, scope: !51)
!51 = distinct !DILexicalBlock(scope: !46, file: !3, line: 22, column: 12)
!52 = !DILocation(line: 24, column: 11, scope: !51)
!53 = !DILocation(line: 26, column: 5, scope: !39)
!54 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 29, type: !55, scopeLine: 30, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !42)
!55 = !DISubroutineType(types: !56)
!56 = !{!12}
!57 = !DILocalVariable(name: "t1", scope: !54, file: !3, line: 31, type: !58)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !59, line: 31, baseType: !60)
!59 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !61, line: 118, baseType: !62)
!61 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !61, line: 103, size: 65536, elements: !64)
!64 = !{!65, !67, !77}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !63, file: !61, line: 104, baseType: !66, size: 64)
!66 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !63, file: !61, line: 105, baseType: !68, size: 64, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !61, line: 57, size: 192, elements: !70)
!70 = !{!71, !75, !76}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !69, file: !61, line: 58, baseType: !72, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !5}
!75 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !69, file: !61, line: 59, baseType: !5, size: 64, offset: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !69, file: !61, line: 60, baseType: !68, size: 64, offset: 128)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !63, file: !61, line: 106, baseType: !78, size: 65408, offset: 128)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 65408, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 8176)
!81 = !DILocation(line: 31, column: 15, scope: !54)
!82 = !DILocalVariable(name: "t2", scope: !54, file: !3, line: 31, type: !58)
!83 = !DILocation(line: 31, column: 19, scope: !54)
!84 = !DILocation(line: 32, column: 5, scope: !54)
!85 = !DILocation(line: 33, column: 5, scope: !54)
!86 = !DILocation(line: 34, column: 18, scope: !54)
!87 = !DILocation(line: 34, column: 5, scope: !54)
!88 = !DILocalVariable(name: "a", scope: !54, file: !3, line: 35, type: !12)
!89 = !DILocation(line: 35, column: 9, scope: !54)
!90 = !DILocation(line: 35, column: 13, scope: !54)
!91 = !DILocalVariable(name: "c", scope: !54, file: !3, line: 35, type: !12)
!92 = !DILocation(line: 35, column: 16, scope: !54)
!93 = !DILocation(line: 35, column: 20, scope: !54)
!94 = !DILocalVariable(name: "b", scope: !54, file: !3, line: 35, type: !12)
!95 = !DILocation(line: 35, column: 23, scope: !54)
!96 = !DILocation(line: 35, column: 27, scope: !54)
!97 = !DILocation(line: 36, column: 18, scope: !54)
!98 = !DILocation(line: 36, column: 5, scope: !54)
!99 = !DILocation(line: 38, column: 14, scope: !54)
!100 = !DILocation(line: 38, column: 16, scope: !54)
!101 = !DILocation(line: 38, column: 21, scope: !54)
!102 = !DILocation(line: 38, column: 24, scope: !54)
!103 = !DILocation(line: 38, column: 26, scope: !54)
!104 = !DILocation(line: 38, column: 31, scope: !54)
!105 = !DILocation(line: 38, column: 34, scope: !54)
!106 = !DILocation(line: 38, column: 36, scope: !54)
!107 = !DILocation(line: 0, scope: !54)
!108 = !DILocation(line: 38, column: 12, scope: !54)
!109 = !DILocation(line: 38, column: 5, scope: !54)
!110 = !DILocation(line: 39, column: 5, scope: !54)
