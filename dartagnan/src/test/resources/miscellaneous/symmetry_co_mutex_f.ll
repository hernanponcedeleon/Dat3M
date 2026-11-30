; ModuleID = 'benchmarks/miscellaneous/symmetry_co_mutex_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_mutex_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@flag = global i32 0, align 4, !dbg !0
@in = global i32 0, align 4, !dbg !24
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [22 x i8] c"symmetry_co_mutex_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [8 x i8] c"in <= 1\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !37 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !41, !DIExpression(), !42)
  %7 = load atomic i32, ptr @flag seq_cst, align 4, !dbg !43
  store i32 %7, ptr %3, align 4, !dbg !43
  %8 = load i32, ptr %3, align 4, !dbg !43
  %9 = icmp eq i32 %8, 0, !dbg !45
  br i1 %9, label %10, label %15, !dbg !45

10:                                               ; preds = %1
  store i32 1, ptr %4, align 4, !dbg !46
  %11 = load i32, ptr %4, align 4, !dbg !46
  store atomic i32 %11, ptr @flag seq_cst, align 4, !dbg !46
  store i32 1, ptr %5, align 4, !dbg !48
  %12 = load i32, ptr %5, align 4, !dbg !48
  %13 = atomicrmw add ptr @in, i32 %12 seq_cst, align 4, !dbg !48
  store i32 %13, ptr %6, align 4, !dbg !48
  %14 = load i32, ptr %6, align 4, !dbg !48
  br label %15, !dbg !49

15:                                               ; preds = %10, %1
  ret ptr null, !dbg !50
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !51 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x ptr], align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !54, !DIExpression(), !81)
    #dbg_declare(ptr %3, !82, !DIExpression(), !84)
  store i32 0, ptr %3, align 4, !dbg !84
  br label %5, !dbg !85

5:                                                ; preds = %13, %0
  %6 = load i32, ptr %3, align 4, !dbg !86
  %7 = icmp slt i32 %6, 3, !dbg !88
  br i1 %7, label %8, label %16, !dbg !89

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !90
  %10 = sext i32 %9 to i64, !dbg !92
  %11 = getelementptr inbounds [3 x ptr], ptr %2, i64 0, i64 %10, !dbg !92
  %12 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !93
  br label %13, !dbg !94

13:                                               ; preds = %8
  %14 = load i32, ptr %3, align 4, !dbg !95
  %15 = add nsw i32 %14, 1, !dbg !95
  store i32 %15, ptr %3, align 4, !dbg !95
  br label %5, !dbg !96, !llvm.loop !97

16:                                               ; preds = %5
    #dbg_declare(ptr %4, !100, !DIExpression(), !102)
  store i32 0, ptr %4, align 4, !dbg !102
  br label %17, !dbg !103

17:                                               ; preds = %26, %16
  %18 = load i32, ptr %4, align 4, !dbg !104
  %19 = icmp slt i32 %18, 3, !dbg !106
  br i1 %19, label %20, label %29, !dbg !107

20:                                               ; preds = %17
  %21 = load i32, ptr %4, align 4, !dbg !108
  %22 = sext i32 %21 to i64, !dbg !110
  %23 = getelementptr inbounds [3 x ptr], ptr %2, i64 0, i64 %22, !dbg !110
  %24 = load ptr, ptr %23, align 8, !dbg !110
  %25 = call i32 @"\01_pthread_join"(ptr noundef %24, ptr noundef null), !dbg !111
  br label %26, !dbg !112

26:                                               ; preds = %20
  %27 = load i32, ptr %4, align 4, !dbg !113
  %28 = add nsw i32 %27, 1, !dbg !113
  store i32 %28, ptr %4, align 4, !dbg !113
  br label %17, !dbg !114, !llvm.loop !115

29:                                               ; preds = %17
  %30 = load atomic i32, ptr @in seq_cst, align 4, !dbg !117
  %31 = icmp sle i32 %30, 1, !dbg !118
  %32 = xor i1 %31, true, !dbg !119
  %33 = zext i1 %32 to i32, !dbg !119
  %34 = sext i32 %33 to i64, !dbg !119
  %35 = icmp ne i64 %34, 0, !dbg !119
  br i1 %35, label %36, label %38, !dbg !119

36:                                               ; preds = %29
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 31, ptr noundef @.str.1) #3, !dbg !119
  unreachable, !dbg !119

37:                                               ; No predecessors!
  br label %39, !dbg !119

38:                                               ; preds = %29
  br label %39, !dbg !119

39:                                               ; preds = %38, %37
  ret i32 0, !dbg !120
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!30, !31, !32, !33, !34, !35}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!36}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "flag", scope: !2, file: !3, line: 11, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_mutex_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "ed4f47386ad96144095cb2645b41fd79")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0, !24}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 31, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 31, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 176, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 22)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 31, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 8)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "in", scope: !2, file: !3, line: 11, type: !26, isLocal: false, isDefinition: true)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !27, line: 104, baseType: !28)
!27 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!28 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !29)
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!31 = !{i32 7, !"Dwarf Version", i32 5}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 1}
!35 = !{i32 7, !"frame-pointer", i32 4}
!36 = !{!"Homebrew clang version 23.1.0"}
!37 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 13, type: !38, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!38 = !DISubroutineType(types: !39)
!39 = !{!5, !5}
!40 = !{}
!41 = !DILocalVariable(name: "arg", arg: 1, scope: !37, file: !3, line: 13, type: !5)
!42 = !DILocation(line: 13, column: 20, scope: !37)
!43 = !DILocation(line: 15, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !3, line: 15, column: 9)
!45 = !DILocation(line: 15, column: 28, scope: !44)
!46 = !DILocation(line: 16, column: 9, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !3, line: 15, column: 34)
!48 = !DILocation(line: 17, column: 9, scope: !47)
!49 = !DILocation(line: 18, column: 5, scope: !47)
!50 = !DILocation(line: 19, column: 5, scope: !37)
!51 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 22, type: !52, scopeLine: 23, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!52 = !DISubroutineType(types: !53)
!53 = !{!29}
!54 = !DILocalVariable(name: "t", scope: !51, file: !3, line: 24, type: !55)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 192, elements: !79)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !57, line: 31, baseType: !58)
!57 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !59, line: 118, baseType: !60)
!59 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 64)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !59, line: 103, size: 65536, elements: !62)
!62 = !{!63, !65, !75}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !61, file: !59, line: 104, baseType: !64, size: 64)
!64 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !61, file: !59, line: 105, baseType: !66, size: 64, offset: 64)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !59, line: 57, size: 192, elements: !68)
!68 = !{!69, !73, !74}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !67, file: !59, line: 58, baseType: !70, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !5}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !67, file: !59, line: 59, baseType: !5, size: 64, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !67, file: !59, line: 60, baseType: !66, size: 64, offset: 128)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !61, file: !59, line: 106, baseType: !76, size: 65408, offset: 128)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 8176)
!79 = !{!80}
!80 = !DISubrange(count: 3)
!81 = !DILocation(line: 24, column: 15, scope: !51)
!82 = !DILocalVariable(name: "i", scope: !83, file: !3, line: 25, type: !29)
!83 = distinct !DILexicalBlock(scope: !51, file: !3, line: 25, column: 5)
!84 = !DILocation(line: 25, column: 14, scope: !83)
!85 = !DILocation(line: 25, column: 10, scope: !83)
!86 = !DILocation(line: 25, column: 21, scope: !87)
!87 = distinct !DILexicalBlock(scope: !83, file: !3, line: 25, column: 5)
!88 = !DILocation(line: 25, column: 23, scope: !87)
!89 = !DILocation(line: 25, column: 5, scope: !83)
!90 = !DILocation(line: 26, column: 27, scope: !91)
!91 = distinct !DILexicalBlock(scope: !87, file: !3, line: 25, column: 33)
!92 = !DILocation(line: 26, column: 25, scope: !91)
!93 = !DILocation(line: 26, column: 9, scope: !91)
!94 = !DILocation(line: 27, column: 5, scope: !91)
!95 = !DILocation(line: 25, column: 29, scope: !87)
!96 = !DILocation(line: 25, column: 5, scope: !87)
!97 = distinct !{!97, !89, !98, !99}
!98 = !DILocation(line: 27, column: 5, scope: !83)
!99 = !{!"llvm.loop.mustprogress"}
!100 = !DILocalVariable(name: "i", scope: !101, file: !3, line: 28, type: !29)
!101 = distinct !DILexicalBlock(scope: !51, file: !3, line: 28, column: 5)
!102 = !DILocation(line: 28, column: 14, scope: !101)
!103 = !DILocation(line: 28, column: 10, scope: !101)
!104 = !DILocation(line: 28, column: 21, scope: !105)
!105 = distinct !DILexicalBlock(scope: !101, file: !3, line: 28, column: 5)
!106 = !DILocation(line: 28, column: 23, scope: !105)
!107 = !DILocation(line: 28, column: 5, scope: !101)
!108 = !DILocation(line: 29, column: 24, scope: !109)
!109 = distinct !DILexicalBlock(scope: !105, file: !3, line: 28, column: 33)
!110 = !DILocation(line: 29, column: 22, scope: !109)
!111 = !DILocation(line: 29, column: 9, scope: !109)
!112 = !DILocation(line: 30, column: 5, scope: !109)
!113 = !DILocation(line: 28, column: 29, scope: !105)
!114 = !DILocation(line: 28, column: 5, scope: !105)
!115 = distinct !{!115, !107, !116, !99}
!116 = !DILocation(line: 30, column: 5, scope: !101)
!117 = !DILocation(line: 31, column: 12, scope: !51)
!118 = !DILocation(line: 31, column: 15, scope: !51)
!119 = !DILocation(line: 31, column: 5, scope: !51)
!120 = !DILocation(line: 32, column: 5, scope: !51)
