; ModuleID = 'benchmarks/miscellaneous/symmetry_cf_create_gap_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_cf_create_gap_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@y = global i32 0, align 4, !dbg !7
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !13
@.str = private unnamed_addr constant [27 x i8] c"symmetry_cf_create_gap_f.c\00", align 1, !dbg !20
@.str.1 = private unnamed_addr constant [7 x i8] c"x == 0\00", align 1, !dbg !25

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !37 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !41, !DIExpression(), !42)
  %3 = load atomic i32, ptr @y seq_cst, align 4, !dbg !43
  %4 = icmp eq i32 %3, 0, !dbg !45
  br i1 %4, label %5, label %6, !dbg !45

5:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !46
  br label %6, !dbg !48

6:                                                ; preds = %5, %1
  ret ptr null, !dbg !49
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !50 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !53, !DIExpression(), !77)
    #dbg_declare(ptr %3, !78, !DIExpression(), !79)
    #dbg_declare(ptr %4, !80, !DIExpression(), !81)
  %5 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !82
  store atomic i32 1, ptr @y seq_cst, align 4, !dbg !83
  %6 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !84
  %7 = call i32 @pthread_create(ptr noundef %4, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !85
  %8 = load ptr, ptr %2, align 8, !dbg !86
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !87
  %10 = load ptr, ptr %3, align 8, !dbg !88
  %11 = call i32 @"\01_pthread_join"(ptr noundef %10, ptr noundef null), !dbg !89
  %12 = load ptr, ptr %4, align 8, !dbg !90
  %13 = call i32 @"\01_pthread_join"(ptr noundef %12, ptr noundef null), !dbg !91
  %14 = load atomic i32, ptr @x seq_cst, align 4, !dbg !92
  %15 = icmp eq i32 %14, 0, !dbg !93
  %16 = xor i1 %15, true, !dbg !94
  %17 = zext i1 %16 to i32, !dbg !94
  %18 = sext i32 %17 to i64, !dbg !94
  %19 = icmp ne i64 %18, 0, !dbg !94
  br i1 %19, label %20, label %22, !dbg !94

20:                                               ; preds = %0
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 34, ptr noundef @.str.1) #3, !dbg !94
  unreachable, !dbg !94

21:                                               ; No predecessors!
  br label %23, !dbg !94

22:                                               ; preds = %0
  br label %23, !dbg !94

23:                                               ; preds = %22, %21
  ret i32 0, !dbg !95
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
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 13, type: !9, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_cf_create_gap_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "00b902b3ea98d1483cd9767e6dcbe498")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!0, !7, !13, !20, !25}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 13, type: !9, isLocal: false, isDefinition: true)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !10, line: 104, baseType: !11)
!10 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!11 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !12)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !15, isLocal: true, isDefinition: true)
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 40, elements: !18)
!16 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !{!19}
!19 = !DISubrange(count: 5)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 216, elements: !23)
!23 = !{!24}
!24 = !DISubrange(count: 27)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 56, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 7)
!30 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!31 = !{i32 7, !"Dwarf Version", i32 5}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = !{i32 8, !"PIC Level", i32 2}
!34 = !{i32 7, !"uwtable", i32 1}
!35 = !{i32 7, !"frame-pointer", i32 4}
!36 = !{!"Homebrew clang version 23.1.0"}
!37 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 15, type: !38, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!38 = !DISubroutineType(types: !39)
!39 = !{!5, !5}
!40 = !{}
!41 = !DILocalVariable(name: "arg", arg: 1, scope: !37, file: !3, line: 15, type: !5)
!42 = !DILocation(line: 15, column: 20, scope: !37)
!43 = !DILocation(line: 17, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !37, file: !3, line: 17, column: 9)
!45 = !DILocation(line: 17, column: 11, scope: !44)
!46 = !DILocation(line: 18, column: 11, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !3, line: 17, column: 17)
!48 = !DILocation(line: 19, column: 5, scope: !47)
!49 = !DILocation(line: 20, column: 5, scope: !37)
!50 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 23, type: !51, scopeLine: 24, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !40)
!51 = !DISubroutineType(types: !52)
!52 = !{!12}
!53 = !DILocalVariable(name: "t1", scope: !50, file: !3, line: 25, type: !54)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !55, line: 31, baseType: !56)
!55 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !57, line: 118, baseType: !58)
!57 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !57, line: 103, size: 65536, elements: !60)
!60 = !{!61, !63, !73}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !59, file: !57, line: 104, baseType: !62, size: 64)
!62 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !59, file: !57, line: 105, baseType: !64, size: 64, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !57, line: 57, size: 192, elements: !66)
!66 = !{!67, !71, !72}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !65, file: !57, line: 58, baseType: !68, size: 64)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!69 = !DISubroutineType(types: !70)
!70 = !{null, !5}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !65, file: !57, line: 59, baseType: !5, size: 64, offset: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !65, file: !57, line: 60, baseType: !64, size: 64, offset: 128)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !59, file: !57, line: 106, baseType: !74, size: 65408, offset: 128)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 65408, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 8176)
!77 = !DILocation(line: 25, column: 15, scope: !50)
!78 = !DILocalVariable(name: "t2", scope: !50, file: !3, line: 25, type: !54)
!79 = !DILocation(line: 25, column: 19, scope: !50)
!80 = !DILocalVariable(name: "t3", scope: !50, file: !3, line: 25, type: !54)
!81 = !DILocation(line: 25, column: 23, scope: !50)
!82 = !DILocation(line: 26, column: 5, scope: !50)
!83 = !DILocation(line: 27, column: 7, scope: !50)
!84 = !DILocation(line: 28, column: 5, scope: !50)
!85 = !DILocation(line: 29, column: 5, scope: !50)
!86 = !DILocation(line: 30, column: 18, scope: !50)
!87 = !DILocation(line: 30, column: 5, scope: !50)
!88 = !DILocation(line: 31, column: 18, scope: !50)
!89 = !DILocation(line: 31, column: 5, scope: !50)
!90 = !DILocation(line: 32, column: 18, scope: !50)
!91 = !DILocation(line: 32, column: 5, scope: !50)
!92 = !DILocation(line: 34, column: 12, scope: !50)
!93 = !DILocation(line: 34, column: 14, scope: !50)
!94 = !DILocation(line: 34, column: 5, scope: !50)
!95 = !DILocation(line: 35, column: 5, scope: !50)
