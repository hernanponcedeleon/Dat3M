; ModuleID = 'benchmarks/miscellaneous/symmetry_co_lost_update_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_lost_update_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@c = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [28 x i8] c"symmetry_co_lost_update_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [7 x i8] c"c == 3\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !35 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !39, !DIExpression(), !40)
    #dbg_declare(ptr %3, !41, !DIExpression(), !42)
  %6 = load atomic i32, ptr @c seq_cst, align 4, !dbg !43
  store i32 %6, ptr %4, align 4, !dbg !43
  %7 = load i32, ptr %4, align 4, !dbg !43
  store i32 %7, ptr %3, align 4, !dbg !42
  %8 = load i32, ptr %3, align 4, !dbg !44
  %9 = add nsw i32 %8, 1, !dbg !45
  store i32 %9, ptr %5, align 4, !dbg !46
  %10 = load i32, ptr %5, align 4, !dbg !46
  store atomic i32 %10, ptr @c seq_cst, align 4, !dbg !46
  ret ptr null, !dbg !47
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !48 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x ptr], align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !51, !DIExpression(), !78)
    #dbg_declare(ptr %3, !79, !DIExpression(), !81)
  store i32 0, ptr %3, align 4, !dbg !81
  br label %5, !dbg !82

5:                                                ; preds = %13, %0
  %6 = load i32, ptr %3, align 4, !dbg !83
  %7 = icmp slt i32 %6, 3, !dbg !85
  br i1 %7, label %8, label %16, !dbg !86

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !87
  %10 = sext i32 %9 to i64, !dbg !89
  %11 = getelementptr inbounds [3 x ptr], ptr %2, i64 0, i64 %10, !dbg !89
  %12 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !90
  br label %13, !dbg !91

13:                                               ; preds = %8
  %14 = load i32, ptr %3, align 4, !dbg !92
  %15 = add nsw i32 %14, 1, !dbg !92
  store i32 %15, ptr %3, align 4, !dbg !92
  br label %5, !dbg !93, !llvm.loop !94

16:                                               ; preds = %5
    #dbg_declare(ptr %4, !97, !DIExpression(), !99)
  store i32 0, ptr %4, align 4, !dbg !99
  br label %17, !dbg !100

17:                                               ; preds = %26, %16
  %18 = load i32, ptr %4, align 4, !dbg !101
  %19 = icmp slt i32 %18, 3, !dbg !103
  br i1 %19, label %20, label %29, !dbg !104

20:                                               ; preds = %17
  %21 = load i32, ptr %4, align 4, !dbg !105
  %22 = sext i32 %21 to i64, !dbg !107
  %23 = getelementptr inbounds [3 x ptr], ptr %2, i64 0, i64 %22, !dbg !107
  %24 = load ptr, ptr %23, align 8, !dbg !107
  %25 = call i32 @"\01_pthread_join"(ptr noundef %24, ptr noundef null), !dbg !108
  br label %26, !dbg !109

26:                                               ; preds = %20
  %27 = load i32, ptr %4, align 4, !dbg !110
  %28 = add nsw i32 %27, 1, !dbg !110
  store i32 %28, ptr %4, align 4, !dbg !110
  br label %17, !dbg !111, !llvm.loop !112

29:                                               ; preds = %17
  %30 = load atomic i32, ptr @c seq_cst, align 4, !dbg !114
  %31 = icmp eq i32 %30, 3, !dbg !115
  %32 = xor i1 %31, true, !dbg !116
  %33 = zext i1 %32 to i32, !dbg !116
  %34 = sext i32 %33 to i64, !dbg !116
  %35 = icmp ne i64 %34, 0, !dbg !116
  br i1 %35, label %36, label %38, !dbg !116

36:                                               ; preds = %29
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 29, ptr noundef @.str.1) #3, !dbg !116
  unreachable, !dbg !116

37:                                               ; No predecessors!
  br label %39, !dbg !116

38:                                               ; preds = %29
  br label %39, !dbg !116

39:                                               ; preds = %38, %37
  ret i32 0, !dbg !117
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
!1 = distinct !DIGlobalVariable(name: "c", scope: !2, file: !3, line: 11, type: !24, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_lost_update_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "630c38328582927d86f5f686c63411a0")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 29, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 29, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 28)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 29, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 56, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 7)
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
!35 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 13, type: !36, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!36 = !DISubroutineType(types: !37)
!37 = !{!5, !5}
!38 = !{}
!39 = !DILocalVariable(name: "arg", arg: 1, scope: !35, file: !3, line: 13, type: !5)
!40 = !DILocation(line: 13, column: 20, scope: !35)
!41 = !DILocalVariable(name: "r", scope: !35, file: !3, line: 15, type: !27)
!42 = !DILocation(line: 15, column: 9, scope: !35)
!43 = !DILocation(line: 15, column: 13, scope: !35)
!44 = !DILocation(line: 16, column: 22, scope: !35)
!45 = !DILocation(line: 16, column: 24, scope: !35)
!46 = !DILocation(line: 16, column: 5, scope: !35)
!47 = !DILocation(line: 17, column: 5, scope: !35)
!48 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 20, type: !49, scopeLine: 21, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!49 = !DISubroutineType(types: !50)
!50 = !{!27}
!51 = !DILocalVariable(name: "t", scope: !48, file: !3, line: 22, type: !52)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 192, elements: !76)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !54, line: 31, baseType: !55)
!54 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !56, line: 118, baseType: !57)
!56 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !56, line: 103, size: 65536, elements: !59)
!59 = !{!60, !62, !72}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !58, file: !56, line: 104, baseType: !61, size: 64)
!61 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !58, file: !56, line: 105, baseType: !63, size: 64, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !56, line: 57, size: 192, elements: !65)
!65 = !{!66, !70, !71}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !64, file: !56, line: 58, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !5}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !64, file: !56, line: 59, baseType: !5, size: 64, offset: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !64, file: !56, line: 60, baseType: !63, size: 64, offset: 128)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !58, file: !56, line: 106, baseType: !73, size: 65408, offset: 128)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 8176)
!76 = !{!77}
!77 = !DISubrange(count: 3)
!78 = !DILocation(line: 22, column: 15, scope: !48)
!79 = !DILocalVariable(name: "i", scope: !80, file: !3, line: 23, type: !27)
!80 = distinct !DILexicalBlock(scope: !48, file: !3, line: 23, column: 5)
!81 = !DILocation(line: 23, column: 14, scope: !80)
!82 = !DILocation(line: 23, column: 10, scope: !80)
!83 = !DILocation(line: 23, column: 21, scope: !84)
!84 = distinct !DILexicalBlock(scope: !80, file: !3, line: 23, column: 5)
!85 = !DILocation(line: 23, column: 23, scope: !84)
!86 = !DILocation(line: 23, column: 5, scope: !80)
!87 = !DILocation(line: 24, column: 27, scope: !88)
!88 = distinct !DILexicalBlock(scope: !84, file: !3, line: 23, column: 33)
!89 = !DILocation(line: 24, column: 25, scope: !88)
!90 = !DILocation(line: 24, column: 9, scope: !88)
!91 = !DILocation(line: 25, column: 5, scope: !88)
!92 = !DILocation(line: 23, column: 29, scope: !84)
!93 = !DILocation(line: 23, column: 5, scope: !84)
!94 = distinct !{!94, !86, !95, !96}
!95 = !DILocation(line: 25, column: 5, scope: !80)
!96 = !{!"llvm.loop.mustprogress"}
!97 = !DILocalVariable(name: "i", scope: !98, file: !3, line: 26, type: !27)
!98 = distinct !DILexicalBlock(scope: !48, file: !3, line: 26, column: 5)
!99 = !DILocation(line: 26, column: 14, scope: !98)
!100 = !DILocation(line: 26, column: 10, scope: !98)
!101 = !DILocation(line: 26, column: 21, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !3, line: 26, column: 5)
!103 = !DILocation(line: 26, column: 23, scope: !102)
!104 = !DILocation(line: 26, column: 5, scope: !98)
!105 = !DILocation(line: 27, column: 24, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !3, line: 26, column: 33)
!107 = !DILocation(line: 27, column: 22, scope: !106)
!108 = !DILocation(line: 27, column: 9, scope: !106)
!109 = !DILocation(line: 28, column: 5, scope: !106)
!110 = !DILocation(line: 26, column: 29, scope: !102)
!111 = !DILocation(line: 26, column: 5, scope: !102)
!112 = distinct !{!112, !104, !113, !96}
!113 = !DILocation(line: 28, column: 5, scope: !98)
!114 = !DILocation(line: 29, column: 12, scope: !48)
!115 = !DILocation(line: 29, column: 14, scope: !48)
!116 = !DILocation(line: 29, column: 5, scope: !48)
!117 = !DILocation(line: 30, column: 5, scope: !48)
