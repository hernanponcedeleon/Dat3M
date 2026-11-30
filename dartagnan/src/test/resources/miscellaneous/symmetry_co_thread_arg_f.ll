; ModuleID = 'benchmarks/miscellaneous/symmetry_co_thread_arg_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_thread_arg_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@y = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !12
@.str = private unnamed_addr constant [27 x i8] c"symmetry_co_thread_arg_f.c\00", align 1, !dbg !19
@.str.1 = private unnamed_addr constant [7 x i8] c"k == 0\00", align 1, !dbg !24

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !40 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !44, !DIExpression(), !45)
  %4 = load ptr, ptr %2, align 8, !dbg !46
  %5 = ptrtoint ptr %4 to i64, !dbg !48
  %6 = icmp ne i64 %5, 0, !dbg !48
  br i1 %6, label %7, label %9, !dbg !48

7:                                                ; preds = %1
  store i32 1, ptr %3, align 4, !dbg !49
  %8 = load i32, ptr %3, align 4, !dbg !49
  store atomic i32 %8, ptr @y seq_cst, align 4, !dbg !49
  br label %9, !dbg !51

9:                                                ; preds = %7, %1
  ret ptr null, !dbg !52
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !53 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x ptr], align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !56, !DIExpression(), !82)
    #dbg_declare(ptr %3, !83, !DIExpression(), !84)
  %6 = call i32 @__VERIFIER_nondet_int(), !dbg !85
  store i32 %6, ptr %3, align 4, !dbg !84
  %7 = load i32, ptr %3, align 4, !dbg !86
  %8 = icmp eq i32 %7, 0, !dbg !87
  br i1 %8, label %12, label %9, !dbg !88

9:                                                ; preds = %0
  %10 = load i32, ptr %3, align 4, !dbg !89
  %11 = icmp eq i32 %10, 1, !dbg !90
  br label %12, !dbg !88

12:                                               ; preds = %9, %0
  %13 = phi i1 [ true, %0 ], [ %11, %9 ]
  %14 = zext i1 %13 to i32, !dbg !88
  call void @__VERIFIER_assume(i32 noundef %14), !dbg !91
    #dbg_declare(ptr %4, !92, !DIExpression(), !94)
  store i32 0, ptr %4, align 4, !dbg !94
  br label %15, !dbg !95

15:                                               ; preds = %29, %12
  %16 = load i32, ptr %4, align 4, !dbg !96
  %17 = icmp slt i32 %16, 2, !dbg !98
  br i1 %17, label %18, label %32, !dbg !99

18:                                               ; preds = %15
  %19 = load i32, ptr %4, align 4, !dbg !100
  %20 = sext i32 %19 to i64, !dbg !102
  %21 = getelementptr inbounds [2 x ptr], ptr %2, i64 0, i64 %20, !dbg !102
  %22 = load i32, ptr %4, align 4, !dbg !103
  %23 = load i32, ptr %3, align 4, !dbg !104
  %24 = icmp eq i32 %22, %23, !dbg !105
  %25 = zext i1 %24 to i32, !dbg !105
  %26 = sext i32 %25 to i64, !dbg !106
  %27 = inttoptr i64 %26 to ptr, !dbg !107
  %28 = call i32 @pthread_create(ptr noundef %21, ptr noundef null, ptr noundef @worker, ptr noundef %27), !dbg !108
  br label %29, !dbg !109

29:                                               ; preds = %18
  %30 = load i32, ptr %4, align 4, !dbg !110
  %31 = add nsw i32 %30, 1, !dbg !110
  store i32 %31, ptr %4, align 4, !dbg !110
  br label %15, !dbg !111, !llvm.loop !112

32:                                               ; preds = %15
    #dbg_declare(ptr %5, !115, !DIExpression(), !117)
  store i32 0, ptr %5, align 4, !dbg !117
  br label %33, !dbg !118

33:                                               ; preds = %42, %32
  %34 = load i32, ptr %5, align 4, !dbg !119
  %35 = icmp slt i32 %34, 2, !dbg !121
  br i1 %35, label %36, label %45, !dbg !122

36:                                               ; preds = %33
  %37 = load i32, ptr %5, align 4, !dbg !123
  %38 = sext i32 %37 to i64, !dbg !125
  %39 = getelementptr inbounds [2 x ptr], ptr %2, i64 0, i64 %38, !dbg !125
  %40 = load ptr, ptr %39, align 8, !dbg !125
  %41 = call i32 @"\01_pthread_join"(ptr noundef %40, ptr noundef null), !dbg !126
  br label %42, !dbg !127

42:                                               ; preds = %36
  %43 = load i32, ptr %5, align 4, !dbg !128
  %44 = add nsw i32 %43, 1, !dbg !128
  store i32 %44, ptr %5, align 4, !dbg !128
  br label %33, !dbg !129, !llvm.loop !130

45:                                               ; preds = %33
  %46 = load i32, ptr %3, align 4, !dbg !132
  %47 = icmp eq i32 %46, 0, !dbg !133
  %48 = xor i1 %47, true, !dbg !134
  %49 = zext i1 %48 to i32, !dbg !134
  %50 = sext i32 %49 to i64, !dbg !134
  %51 = icmp ne i64 %50, 0, !dbg !134
  br i1 %51, label %52, label %54, !dbg !134

52:                                               ; preds = %45
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 37, ptr noundef @.str.1) #3, !dbg !134
  unreachable, !dbg !134

53:                                               ; No predecessors!
  br label %55, !dbg !134

54:                                               ; preds = %45
  br label %55, !dbg !134

55:                                               ; preds = %54, %53
  ret i32 0, !dbg !135
}

declare i32 @__VERIFIER_nondet_int() #1

declare void @__VERIFIER_assume(i32 noundef) #1

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!33, !34, !35, !36, !37, !38}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!39}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 16, type: !29, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_thread_arg_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "ec4bd06f71bad9d1c57701be73b038bd")
!4 = !{!5, !10}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 32, baseType: !7)
!6 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_types/_intptr_t.h", directory: "", checksumkind: CSK_MD5, checksum: "e478ba47270923b1cca6659f19f02db1")
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_intptr_t", file: !8, line: 40, baseType: !9)
!8 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/arm/_types.h", directory: "", checksumkind: CSK_MD5, checksum: "b270144f57ae258d0ce80b8f87be068c")
!9 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!11 = !{!12, !19, !24, !0}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 40, elements: !17)
!15 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!17 = !{!18}
!18 = !DISubrange(count: 5)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 216, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 27)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 37, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 56, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 7)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !30, line: 104, baseType: !31)
!30 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!31 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !32)
!32 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!33 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!34 = !{i32 7, !"Dwarf Version", i32 5}
!35 = !{i32 2, !"Debug Info Version", i32 3}
!36 = !{i32 8, !"PIC Level", i32 2}
!37 = !{i32 7, !"uwtable", i32 1}
!38 = !{i32 7, !"frame-pointer", i32 4}
!39 = !{!"Homebrew clang version 23.1.0"}
!40 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 18, type: !41, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !43)
!41 = !DISubroutineType(types: !42)
!42 = !{!10, !10}
!43 = !{}
!44 = !DILocalVariable(name: "arg", arg: 1, scope: !40, file: !3, line: 18, type: !10)
!45 = !DILocation(line: 18, column: 20, scope: !40)
!46 = !DILocation(line: 20, column: 20, scope: !47)
!47 = distinct !DILexicalBlock(scope: !40, file: !3, line: 20, column: 9)
!48 = !DILocation(line: 20, column: 9, scope: !47)
!49 = !DILocation(line: 21, column: 9, scope: !50)
!50 = distinct !DILexicalBlock(scope: !47, file: !3, line: 20, column: 25)
!51 = !DILocation(line: 22, column: 5, scope: !50)
!52 = !DILocation(line: 23, column: 5, scope: !40)
!53 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !54, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !43)
!54 = !DISubroutineType(types: !55)
!55 = !{!32}
!56 = !DILocalVariable(name: "t", scope: !53, file: !3, line: 28, type: !57)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !58, size: 128, elements: !80)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !59, line: 31, baseType: !60)
!59 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !61, line: 118, baseType: !62)
!61 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !61, line: 103, size: 65536, elements: !64)
!64 = !{!65, !66, !76}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !63, file: !61, line: 104, baseType: !9, size: 64)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !63, file: !61, line: 105, baseType: !67, size: 64, offset: 64)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !61, line: 57, size: 192, elements: !69)
!69 = !{!70, !74, !75}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !68, file: !61, line: 58, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DISubroutineType(types: !73)
!73 = !{null, !10}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !68, file: !61, line: 59, baseType: !10, size: 64, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !68, file: !61, line: 60, baseType: !67, size: 64, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !63, file: !61, line: 106, baseType: !77, size: 65408, offset: 128)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 65408, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 8176)
!80 = !{!81}
!81 = !DISubrange(count: 2)
!82 = !DILocation(line: 28, column: 15, scope: !53)
!83 = !DILocalVariable(name: "k", scope: !53, file: !3, line: 29, type: !32)
!84 = !DILocation(line: 29, column: 9, scope: !53)
!85 = !DILocation(line: 29, column: 13, scope: !53)
!86 = !DILocation(line: 30, column: 23, scope: !53)
!87 = !DILocation(line: 30, column: 25, scope: !53)
!88 = !DILocation(line: 30, column: 30, scope: !53)
!89 = !DILocation(line: 30, column: 33, scope: !53)
!90 = !DILocation(line: 30, column: 35, scope: !53)
!91 = !DILocation(line: 30, column: 5, scope: !53)
!92 = !DILocalVariable(name: "i", scope: !93, file: !3, line: 31, type: !32)
!93 = distinct !DILexicalBlock(scope: !53, file: !3, line: 31, column: 5)
!94 = !DILocation(line: 31, column: 14, scope: !93)
!95 = !DILocation(line: 31, column: 10, scope: !93)
!96 = !DILocation(line: 31, column: 21, scope: !97)
!97 = distinct !DILexicalBlock(scope: !93, file: !3, line: 31, column: 5)
!98 = !DILocation(line: 31, column: 23, scope: !97)
!99 = !DILocation(line: 31, column: 5, scope: !93)
!100 = !DILocation(line: 32, column: 27, scope: !101)
!101 = distinct !DILexicalBlock(scope: !97, file: !3, line: 31, column: 33)
!102 = !DILocation(line: 32, column: 25, scope: !101)
!103 = !DILocation(line: 32, column: 66, scope: !101)
!104 = !DILocation(line: 32, column: 71, scope: !101)
!105 = !DILocation(line: 32, column: 68, scope: !101)
!106 = !DILocation(line: 32, column: 54, scope: !101)
!107 = !DILocation(line: 32, column: 45, scope: !101)
!108 = !DILocation(line: 32, column: 9, scope: !101)
!109 = !DILocation(line: 33, column: 5, scope: !101)
!110 = !DILocation(line: 31, column: 29, scope: !97)
!111 = !DILocation(line: 31, column: 5, scope: !97)
!112 = distinct !{!112, !99, !113, !114}
!113 = !DILocation(line: 33, column: 5, scope: !93)
!114 = !{!"llvm.loop.mustprogress"}
!115 = !DILocalVariable(name: "i", scope: !116, file: !3, line: 34, type: !32)
!116 = distinct !DILexicalBlock(scope: !53, file: !3, line: 34, column: 5)
!117 = !DILocation(line: 34, column: 14, scope: !116)
!118 = !DILocation(line: 34, column: 10, scope: !116)
!119 = !DILocation(line: 34, column: 21, scope: !120)
!120 = distinct !DILexicalBlock(scope: !116, file: !3, line: 34, column: 5)
!121 = !DILocation(line: 34, column: 23, scope: !120)
!122 = !DILocation(line: 34, column: 5, scope: !116)
!123 = !DILocation(line: 35, column: 24, scope: !124)
!124 = distinct !DILexicalBlock(scope: !120, file: !3, line: 34, column: 33)
!125 = !DILocation(line: 35, column: 22, scope: !124)
!126 = !DILocation(line: 35, column: 9, scope: !124)
!127 = !DILocation(line: 36, column: 5, scope: !124)
!128 = !DILocation(line: 34, column: 29, scope: !120)
!129 = !DILocation(line: 34, column: 5, scope: !120)
!130 = distinct !{!130, !122, !131, !114}
!131 = !DILocation(line: 36, column: 5, scope: !116)
!132 = !DILocation(line: 37, column: 12, scope: !53)
!133 = !DILocation(line: 37, column: 14, scope: !53)
!134 = !DILocation(line: 37, column: 5, scope: !53)
!135 = !DILocation(line: 38, column: 5, scope: !53)
