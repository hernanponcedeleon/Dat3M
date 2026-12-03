; ModuleID = 'benchmarks/miscellaneous/symmetry_co_alloc_layout_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_alloc_layout_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@published = global ptr null, align 8, !dbg !0
@lock = global i32 0, align 4, !dbg !47
@sum = global i32 0, align 4, !dbg !45
@x = global i32 0, align 4, !dbg !40
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !23
@.str = private unnamed_addr constant [29 x i8] c"symmetry_co_alloc_layout_f.c\00", align 1, !dbg !30
@.str.1 = private unnamed_addr constant [35 x i8] c"!(sum == 1 && p != NULL && x == 0)\00", align 1, !dbg !35

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !59 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !63, !DIExpression(), !64)
    #dbg_declare(ptr %3, !65, !DIExpression(), !66)
  %9 = call i32 @__VERIFIER_nondet_int(), !dbg !67
  %10 = icmp ne i32 %9, 0, !dbg !68
  %11 = xor i1 %10, true, !dbg !68
  %12 = xor i1 %11, true, !dbg !69
  %13 = zext i1 %12 to i32, !dbg !69
  store i32 %13, ptr %3, align 4, !dbg !66
  %14 = load i32, ptr %3, align 4, !dbg !70
  %15 = mul nsw i32 8, %14, !dbg !71
  %16 = add nsw i32 8, %15, !dbg !72
  %17 = zext i32 %16 to i64, !dbg !73
  %18 = call ptr @llvm.stacksave.p0(), !dbg !73
  store ptr %18, ptr %4, align 8, !dbg !73
  %19 = alloca i8, i64 %17, align 16, !dbg !73
  store i64 %17, ptr %5, align 8, !dbg !73
    #dbg_declare(ptr %5, !74, !DIExpression(), !75)
    #dbg_declare(ptr %19, !76, !DIExpression(), !80)
  %20 = getelementptr inbounds i8, ptr %19, i64 0, !dbg !81
  store volatile i8 1, ptr %20, align 16, !dbg !82
  store atomic ptr %19, ptr @published seq_cst, align 8, !dbg !83
  store i32 1, ptr %6, align 4, !dbg !84
  %21 = load i32, ptr %6, align 4, !dbg !84
  %22 = atomicrmw xchg ptr @lock, i32 %21 acquire, align 4, !dbg !84
  store i32 %22, ptr %7, align 4, !dbg !84
  %23 = load i32, ptr %7, align 4, !dbg !84
  %24 = icmp ne i32 %23, 0, !dbg !84
  br i1 %24, label %31, label %25, !dbg !86

25:                                               ; preds = %1
  %26 = load i32, ptr %3, align 4, !dbg !87
  %27 = atomicrmw add ptr @sum, i32 %26 seq_cst, align 4, !dbg !89
  %28 = add i32 %27, %26, !dbg !89
  %29 = load i32, ptr %3, align 4, !dbg !90
  store atomic i32 %29, ptr @x seq_cst, align 4, !dbg !91
  store i32 0, ptr %8, align 4, !dbg !92
  %30 = load i32, ptr %8, align 4, !dbg !92
  store atomic i32 %30, ptr @lock release, align 4, !dbg !92
  br label %31, !dbg !93

31:                                               ; preds = %25, %1
  %32 = load ptr, ptr %4, align 8, !dbg !94
  call void @llvm.stackrestore.p0(ptr %32), !dbg !94
  ret ptr null, !dbg !94
}

declare i32 @__VERIFIER_nondet_int() #1

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #2

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare void @llvm.stackrestore.p0(ptr) #2

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !95 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !98, !DIExpression(), !122)
    #dbg_declare(ptr %3, !123, !DIExpression(), !124)
  %5 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !125
  %6 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !126
    #dbg_declare(ptr %4, !127, !DIExpression(), !128)
  %7 = call ptr @malloc(i64 noundef -108) #5, !dbg !129
  store ptr %7, ptr %4, align 8, !dbg !128
  %8 = load ptr, ptr %2, align 8, !dbg !130
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !131
  %10 = load ptr, ptr %3, align 8, !dbg !132
  %11 = call i32 @"\01_pthread_join"(ptr noundef %10, ptr noundef null), !dbg !133
  %12 = load atomic i32, ptr @sum seq_cst, align 4, !dbg !134
  %13 = icmp eq i32 %12, 1, !dbg !135
  br i1 %13, label %14, label %20, !dbg !136

14:                                               ; preds = %0
  %15 = load ptr, ptr %4, align 8, !dbg !137
  %16 = icmp ne ptr %15, null, !dbg !138
  br i1 %16, label %17, label %20, !dbg !139

17:                                               ; preds = %14
  %18 = load atomic i32, ptr @x seq_cst, align 4, !dbg !140
  %19 = icmp eq i32 %18, 0, !dbg !141
  br label %20

20:                                               ; preds = %17, %14, %0
  %21 = phi i1 [ false, %14 ], [ false, %0 ], [ %19, %17 ], !dbg !142
  %22 = xor i1 %21, true, !dbg !143
  %23 = xor i1 %22, true, !dbg !144
  %24 = zext i1 %23 to i32, !dbg !144
  %25 = sext i32 %24 to i64, !dbg !144
  %26 = icmp ne i64 %25, 0, !dbg !144
  br i1 %26, label %27, label %29, !dbg !144

27:                                               ; preds = %20
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 43, ptr noundef @.str.1) #6, !dbg !144
  unreachable, !dbg !144

28:                                               ; No predecessors!
  br label %30, !dbg !144

29:                                               ; preds = %20
  br label %30, !dbg !144

30:                                               ; preds = %29, %28
  ret i32 0, !dbg !145
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: allocsize(0)
declare ptr @malloc(i64 noundef) #3

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #4

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { nocallback nofree nosync nounwind willreturn }
attributes #3 = { allocsize(0) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #4 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #5 = { allocsize(0) }
attributes #6 = { cold noreturn }

!llvm.module.flags = !{!52, !53, !54, !55, !56, !57}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!58}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "published", scope: !2, file: !3, line: 18, type: !49, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !15, globals: !22, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_alloc_layout_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "37ed65e2e17ff18f526829da813a1313")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "memory_order", file: !6, line: 68, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14}
!9 = !DIEnumerator(name: "memory_order_relaxed", value: 0)
!10 = !DIEnumerator(name: "memory_order_consume", value: 1)
!11 = !DIEnumerator(name: "memory_order_acquire", value: 2)
!12 = !DIEnumerator(name: "memory_order_release", value: 3)
!13 = !DIEnumerator(name: "memory_order_acq_rel", value: 4)
!14 = !DIEnumerator(name: "memory_order_seq_cst", value: 5)
!15 = !{!16, !17}
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !18, line: 50, baseType: !19)
!18 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_types/_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "f7981334d28e0c246f35cd24042aa2a4")
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_size_t", file: !20, line: 87, baseType: !21)
!20 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/arm/_types.h", directory: "", checksumkind: CSK_MD5, checksum: "b270144f57ae258d0ce80b8f87be068c")
!21 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!22 = !{!23, !30, !35, !40, !45, !47, !0}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 40, elements: !28)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!27 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!28 = !{!29}
!29 = !DISubrange(count: 5)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 232, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 29)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !3, line: 43, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 280, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 35)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 17, type: !42, isLocal: false, isDefinition: true)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !6, line: 104, baseType: !43)
!43 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !44)
!44 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "sum", scope: !2, file: !3, line: 17, type: !42, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 17, type: !42, isLocal: false, isDefinition: true)
!49 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !50)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !27)
!52 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!53 = !{i32 7, !"Dwarf Version", i32 5}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"uwtable", i32 1}
!57 = !{i32 7, !"frame-pointer", i32 4}
!58 = !{!"Homebrew clang version 23.1.0"}
!59 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 20, type: !60, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !62)
!60 = !DISubroutineType(types: !61)
!61 = !{!16, !16}
!62 = !{}
!63 = !DILocalVariable(name: "arg", arg: 1, scope: !59, file: !3, line: 20, type: !16)
!64 = !DILocation(line: 20, column: 20, scope: !59)
!65 = !DILocalVariable(name: "b", scope: !59, file: !3, line: 22, type: !44)
!66 = !DILocation(line: 22, column: 9, scope: !59)
!67 = !DILocation(line: 22, column: 15, scope: !59)
!68 = !DILocation(line: 22, column: 14, scope: !59)
!69 = !DILocation(line: 22, column: 13, scope: !59)
!70 = !DILocation(line: 23, column: 46, scope: !59)
!71 = !DILocation(line: 23, column: 44, scope: !59)
!72 = !DILocation(line: 23, column: 40, scope: !59)
!73 = !DILocation(line: 23, column: 5, scope: !59)
!74 = !DILocalVariable(name: "__vla_expr0", scope: !59, type: !21, flags: DIFlagArtificial)
!75 = !DILocation(line: 0, scope: !59)
!76 = !DILocalVariable(name: "local", scope: !59, file: !3, line: 23, type: !77, align: 128)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: !74)
!80 = !DILocation(line: 23, column: 32, scope: !59)
!81 = !DILocation(line: 24, column: 5, scope: !59)
!82 = !DILocation(line: 24, column: 14, scope: !59)
!83 = !DILocation(line: 25, column: 15, scope: !59)
!84 = !DILocation(line: 26, column: 10, scope: !85)
!85 = distinct !DILexicalBlock(scope: !59, file: !3, line: 26, column: 9)
!86 = !DILocation(line: 26, column: 9, scope: !85)
!87 = !DILocation(line: 27, column: 16, scope: !88)
!88 = distinct !DILexicalBlock(scope: !85, file: !3, line: 26, column: 68)
!89 = !DILocation(line: 27, column: 13, scope: !88)
!90 = !DILocation(line: 28, column: 13, scope: !88)
!91 = !DILocation(line: 28, column: 11, scope: !88)
!92 = !DILocation(line: 29, column: 9, scope: !88)
!93 = !DILocation(line: 30, column: 5, scope: !88)
!94 = !DILocation(line: 32, column: 1, scope: !59)
!95 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 34, type: !96, scopeLine: 35, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !62)
!96 = !DISubroutineType(types: !97)
!97 = !{!44}
!98 = !DILocalVariable(name: "t1", scope: !95, file: !3, line: 36, type: !99)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !100, line: 31, baseType: !101)
!100 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !102, line: 118, baseType: !103)
!102 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !102, line: 103, size: 65536, elements: !105)
!105 = !{!106, !108, !118}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !104, file: !102, line: 104, baseType: !107, size: 64)
!107 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !104, file: !102, line: 105, baseType: !109, size: 64, offset: 64)
!109 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !102, line: 57, size: 192, elements: !111)
!111 = !{!112, !116, !117}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !110, file: !102, line: 58, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 64)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !16}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !110, file: !102, line: 59, baseType: !16, size: 64, offset: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !110, file: !102, line: 60, baseType: !109, size: 64, offset: 128)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !104, file: !102, line: 106, baseType: !119, size: 65408, offset: 128)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 65408, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 8176)
!122 = !DILocation(line: 36, column: 15, scope: !95)
!123 = !DILocalVariable(name: "t2", scope: !95, file: !3, line: 36, type: !99)
!124 = !DILocation(line: 36, column: 19, scope: !95)
!125 = !DILocation(line: 37, column: 5, scope: !95)
!126 = !DILocation(line: 38, column: 5, scope: !95)
!127 = !DILocalVariable(name: "p", scope: !95, file: !3, line: 39, type: !16)
!128 = !DILocation(line: 39, column: 11, scope: !95)
!129 = !DILocation(line: 39, column: 15, scope: !95)
!130 = !DILocation(line: 40, column: 18, scope: !95)
!131 = !DILocation(line: 40, column: 5, scope: !95)
!132 = !DILocation(line: 41, column: 18, scope: !95)
!133 = !DILocation(line: 41, column: 5, scope: !95)
!134 = !DILocation(line: 43, column: 14, scope: !95)
!135 = !DILocation(line: 43, column: 18, scope: !95)
!136 = !DILocation(line: 43, column: 23, scope: !95)
!137 = !DILocation(line: 43, column: 26, scope: !95)
!138 = !DILocation(line: 43, column: 28, scope: !95)
!139 = !DILocation(line: 43, column: 36, scope: !95)
!140 = !DILocation(line: 43, column: 39, scope: !95)
!141 = !DILocation(line: 43, column: 41, scope: !95)
!142 = !DILocation(line: 0, scope: !95)
!143 = !DILocation(line: 43, column: 12, scope: !95)
!144 = !DILocation(line: 43, column: 5, scope: !95)
!145 = !DILocation(line: 44, column: 5, scope: !95)
