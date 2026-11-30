; ModuleID = 'benchmarks/miscellaneous/symmetry_co_nondet_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_nondet_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [23 x i8] c"symmetry_co_nondet_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [17 x i8] c"r == 2 || r == 3\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @independent(ptr noundef %0) #0 !dbg !35 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !39, !DIExpression(), !40)
    #dbg_declare(ptr %3, !41, !DIExpression(), !42)
  %5 = call i32 @__VERIFIER_nondet_int(), !dbg !43
  %6 = icmp ne i32 %5, 0, !dbg !44
  %7 = xor i1 %6, true, !dbg !44
  %8 = xor i1 %7, true, !dbg !45
  %9 = zext i1 %8 to i32, !dbg !45
  store i32 %9, ptr %3, align 4, !dbg !42
    #dbg_declare(ptr %4, !46, !DIExpression(), !47)
  %10 = call i32 @__VERIFIER_nondet_uint(), !dbg !48
  %11 = icmp ne i32 %10, 0, !dbg !49
  %12 = xor i1 %11, true, !dbg !49
  %13 = xor i1 %12, true, !dbg !50
  %14 = zext i1 %13 to i32, !dbg !50
  store i32 %14, ptr %4, align 4, !dbg !47
  %15 = load i32, ptr %3, align 4, !dbg !51
  %16 = mul nsw i32 %15, 2, !dbg !52
  %17 = load i32, ptr %4, align 4, !dbg !53
  %18 = icmp ne i32 %17, 0, !dbg !54
  %19 = xor i1 %18, true, !dbg !54
  %20 = zext i1 %19 to i32, !dbg !54
  %21 = mul nsw i32 %20, 3, !dbg !55
  %22 = add nsw i32 %16, %21, !dbg !56
  store atomic i32 %22, ptr @x seq_cst, align 4, !dbg !57
  ret ptr null, !dbg !58
}

declare i32 @__VERIFIER_nondet_int() #1

declare i32 @__VERIFIER_nondet_uint() #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @correlated(ptr noundef %0) #0 !dbg !59 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !60, !DIExpression(), !61)
    #dbg_declare(ptr %3, !62, !DIExpression(), !63)
  %4 = call i32 @__VERIFIER_nondet_int(), !dbg !64
  %5 = icmp ne i32 %4, 0, !dbg !65
  %6 = xor i1 %5, true, !dbg !65
  %7 = xor i1 %6, true, !dbg !66
  %8 = zext i1 %7 to i32, !dbg !66
  store i32 %8, ptr %3, align 4, !dbg !63
  %9 = call i32 @__VERIFIER_nondet_uint(), !dbg !67
  %10 = load i32, ptr %3, align 4, !dbg !68
  %11 = mul nsw i32 %10, 2, !dbg !69
  %12 = load i32, ptr %3, align 4, !dbg !70
  %13 = icmp ne i32 %12, 0, !dbg !71
  %14 = xor i1 %13, true, !dbg !71
  %15 = zext i1 %14 to i32, !dbg !71
  %16 = mul nsw i32 %15, 3, !dbg !72
  %17 = add nsw i32 %11, %16, !dbg !73
  store atomic i32 %17, ptr @x seq_cst, align 4, !dbg !74
  ret ptr null, !dbg !75
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !76 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !79, !DIExpression(), !103)
    #dbg_declare(ptr %3, !104, !DIExpression(), !105)
  %5 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @independent, ptr noundef null), !dbg !106
  %6 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @correlated, ptr noundef null), !dbg !107
  %7 = load ptr, ptr %2, align 8, !dbg !108
  %8 = call i32 @"\01_pthread_join"(ptr noundef %7, ptr noundef null), !dbg !109
  %9 = load ptr, ptr %3, align 8, !dbg !110
  %10 = call i32 @"\01_pthread_join"(ptr noundef %9, ptr noundef null), !dbg !111
    #dbg_declare(ptr %4, !112, !DIExpression(), !113)
  %11 = load atomic i32, ptr @x seq_cst, align 4, !dbg !114
  store i32 %11, ptr %4, align 4, !dbg !113
  %12 = load i32, ptr %4, align 4, !dbg !115
  %13 = icmp eq i32 %12, 2, !dbg !116
  br i1 %13, label %17, label %14, !dbg !117

14:                                               ; preds = %0
  %15 = load i32, ptr %4, align 4, !dbg !118
  %16 = icmp eq i32 %15, 3, !dbg !119
  br label %17, !dbg !117

17:                                               ; preds = %14, %0
  %18 = phi i1 [ true, %0 ], [ %16, %14 ]
  %19 = xor i1 %18, true, !dbg !120
  %20 = zext i1 %19 to i32, !dbg !120
  %21 = sext i32 %20 to i64, !dbg !120
  %22 = icmp ne i64 %21, 0, !dbg !120
  br i1 %22, label %23, label %25, !dbg !120

23:                                               ; preds = %17
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 43, ptr noundef @.str.1) #3, !dbg !120
  unreachable, !dbg !120

24:                                               ; No predecessors!
  br label %26, !dbg !120

25:                                               ; preds = %17
  br label %26, !dbg !120

26:                                               ; preds = %25, %24
  ret i32 0, !dbg !121
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!28, !29, !30, !31, !32, !33}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!34}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 16, type: !24, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_nondet_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "77afffbc8e2f31ed9f28df807a3e09e9")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 184, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 23)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 136, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !25, line: 104, baseType: !26)
!25 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!26 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !27)
!27 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!28 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!29 = !{i32 7, !"Dwarf Version", i32 5}
!30 = !{i32 2, !"Debug Info Version", i32 3}
!31 = !{i32 8, !"PIC Level", i32 2}
!32 = !{i32 7, !"uwtable", i32 1}
!33 = !{i32 7, !"frame-pointer", i32 4}
!34 = !{!"Homebrew clang version 23.1.0"}
!35 = distinct !DISubprogram(name: "independent", scope: !3, file: !3, line: 18, type: !36, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!36 = !DISubroutineType(types: !37)
!37 = !{!5, !5}
!38 = !{}
!39 = !DILocalVariable(name: "arg", arg: 1, scope: !35, file: !3, line: 18, type: !5)
!40 = !DILocation(line: 18, column: 25, scope: !35)
!41 = !DILocalVariable(name: "a", scope: !35, file: !3, line: 20, type: !27)
!42 = !DILocation(line: 20, column: 9, scope: !35)
!43 = !DILocation(line: 20, column: 15, scope: !35)
!44 = !DILocation(line: 20, column: 14, scope: !35)
!45 = !DILocation(line: 20, column: 13, scope: !35)
!46 = !DILocalVariable(name: "b", scope: !35, file: !3, line: 21, type: !27)
!47 = !DILocation(line: 21, column: 9, scope: !35)
!48 = !DILocation(line: 21, column: 15, scope: !35)
!49 = !DILocation(line: 21, column: 14, scope: !35)
!50 = !DILocation(line: 21, column: 13, scope: !35)
!51 = !DILocation(line: 22, column: 9, scope: !35)
!52 = !DILocation(line: 22, column: 11, scope: !35)
!53 = !DILocation(line: 22, column: 18, scope: !35)
!54 = !DILocation(line: 22, column: 17, scope: !35)
!55 = !DILocation(line: 22, column: 20, scope: !35)
!56 = !DILocation(line: 22, column: 15, scope: !35)
!57 = !DILocation(line: 22, column: 7, scope: !35)
!58 = !DILocation(line: 23, column: 5, scope: !35)
!59 = distinct !DISubprogram(name: "correlated", scope: !3, file: !3, line: 26, type: !36, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!60 = !DILocalVariable(name: "arg", arg: 1, scope: !59, file: !3, line: 26, type: !5)
!61 = !DILocation(line: 26, column: 24, scope: !59)
!62 = !DILocalVariable(name: "a", scope: !59, file: !3, line: 28, type: !27)
!63 = !DILocation(line: 28, column: 9, scope: !59)
!64 = !DILocation(line: 28, column: 15, scope: !59)
!65 = !DILocation(line: 28, column: 14, scope: !59)
!66 = !DILocation(line: 28, column: 13, scope: !59)
!67 = !DILocation(line: 29, column: 12, scope: !59)
!68 = !DILocation(line: 30, column: 9, scope: !59)
!69 = !DILocation(line: 30, column: 11, scope: !59)
!70 = !DILocation(line: 30, column: 18, scope: !59)
!71 = !DILocation(line: 30, column: 17, scope: !59)
!72 = !DILocation(line: 30, column: 20, scope: !59)
!73 = !DILocation(line: 30, column: 15, scope: !59)
!74 = !DILocation(line: 30, column: 7, scope: !59)
!75 = !DILocation(line: 31, column: 5, scope: !59)
!76 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 34, type: !77, scopeLine: 35, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!77 = !DISubroutineType(types: !78)
!78 = !{!27}
!79 = !DILocalVariable(name: "t1", scope: !76, file: !3, line: 36, type: !80)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !81, line: 31, baseType: !82)
!81 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !83, line: 118, baseType: !84)
!83 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !83, line: 103, size: 65536, elements: !86)
!86 = !{!87, !89, !99}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !85, file: !83, line: 104, baseType: !88, size: 64)
!88 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !85, file: !83, line: 105, baseType: !90, size: 64, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 64)
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !83, line: 57, size: 192, elements: !92)
!92 = !{!93, !97, !98}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !91, file: !83, line: 58, baseType: !94, size: 64)
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !95, size: 64)
!95 = !DISubroutineType(types: !96)
!96 = !{null, !5}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !91, file: !83, line: 59, baseType: !5, size: 64, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !91, file: !83, line: 60, baseType: !90, size: 64, offset: 128)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !85, file: !83, line: 106, baseType: !100, size: 65408, offset: 128)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 8176)
!103 = !DILocation(line: 36, column: 15, scope: !76)
!104 = !DILocalVariable(name: "t2", scope: !76, file: !3, line: 36, type: !80)
!105 = !DILocation(line: 36, column: 19, scope: !76)
!106 = !DILocation(line: 37, column: 5, scope: !76)
!107 = !DILocation(line: 38, column: 5, scope: !76)
!108 = !DILocation(line: 39, column: 18, scope: !76)
!109 = !DILocation(line: 39, column: 5, scope: !76)
!110 = !DILocation(line: 40, column: 18, scope: !76)
!111 = !DILocation(line: 40, column: 5, scope: !76)
!112 = !DILocalVariable(name: "r", scope: !76, file: !3, line: 42, type: !27)
!113 = !DILocation(line: 42, column: 9, scope: !76)
!114 = !DILocation(line: 42, column: 13, scope: !76)
!115 = !DILocation(line: 43, column: 12, scope: !76)
!116 = !DILocation(line: 43, column: 14, scope: !76)
!117 = !DILocation(line: 43, column: 19, scope: !76)
!118 = !DILocation(line: 43, column: 22, scope: !76)
!119 = !DILocation(line: 43, column: 24, scope: !76)
!120 = !DILocation(line: 43, column: 5, scope: !76)
!121 = !DILocation(line: 44, column: 5, scope: !76)
