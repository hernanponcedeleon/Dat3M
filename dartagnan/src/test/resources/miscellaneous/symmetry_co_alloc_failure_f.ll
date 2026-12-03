; ModuleID = 'benchmarks/miscellaneous/symmetry_co_alloc_failure_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_co_alloc_failure_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@__func__.main = private unnamed_addr constant [5 x i8] c"main\00", align 1, !dbg !7
@.str = private unnamed_addr constant [30 x i8] c"symmetry_co_alloc_failure_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [7 x i8] c"x == 0\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !35 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !39, !DIExpression(), !40)
    #dbg_declare(ptr %3, !41, !DIExpression(), !42)
  %4 = call ptr @malloc(i64 noundef -9223372036854775808) #4, !dbg !43
  store ptr %4, ptr %3, align 8, !dbg !42
  %5 = load ptr, ptr %3, align 8, !dbg !44
  %6 = icmp eq ptr %5, null, !dbg !46
  br i1 %6, label %7, label %8, !dbg !46

7:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !47
  br label %8, !dbg !49

8:                                                ; preds = %7, %1
  ret ptr null, !dbg !50
}

; Function Attrs: allocsize(0)
declare ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !51 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !54, !DIExpression(), !78)
    #dbg_declare(ptr %3, !79, !DIExpression(), !80)
  %4 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !81
  %5 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !82
  %6 = load ptr, ptr %2, align 8, !dbg !83
  %7 = call i32 @"\01_pthread_join"(ptr noundef %6, ptr noundef null), !dbg !84
  %8 = load ptr, ptr %3, align 8, !dbg !85
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !86
  %10 = load atomic i32, ptr @x seq_cst, align 4, !dbg !87
  %11 = icmp eq i32 %10, 0, !dbg !88
  %12 = xor i1 %11, true, !dbg !89
  %13 = zext i1 %12 to i32, !dbg !89
  %14 = sext i32 %13 to i64, !dbg !89
  %15 = icmp ne i64 %14, 0, !dbg !89
  br i1 %15, label %16, label %18, !dbg !89

16:                                               ; preds = %0
  call void @__assert_rtn(ptr noundef @__func__.main, ptr noundef @.str, i32 noundef 34, ptr noundef @.str.1) #5, !dbg !89
  unreachable, !dbg !89

17:                                               ; No predecessors!
  br label %19, !dbg !89

18:                                               ; preds = %0
  br label %19, !dbg !89

19:                                               ; preds = %18, %17
  ret i32 0, !dbg !90
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #2

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { allocsize(0) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #4 = { allocsize(0) }
attributes #5 = { cold noreturn }

!llvm.module.flags = !{!28, !29, !30, !31, !32, !33}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!34}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 15, type: !24, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_co_alloc_failure_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "5df9dfc3e0a0840aced270467f19966e")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 40, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 5)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 240, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 30)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 34, type: !21, isLocal: true, isDefinition: true)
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
!35 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 17, type: !36, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!36 = !DISubroutineType(types: !37)
!37 = !{!5, !5}
!38 = !{}
!39 = !DILocalVariable(name: "arg", arg: 1, scope: !35, file: !3, line: 17, type: !5)
!40 = !DILocation(line: 17, column: 20, scope: !35)
!41 = !DILocalVariable(name: "p", scope: !35, file: !3, line: 19, type: !5)
!42 = !DILocation(line: 19, column: 11, scope: !35)
!43 = !DILocation(line: 19, column: 15, scope: !35)
!44 = !DILocation(line: 20, column: 9, scope: !45)
!45 = distinct !DILexicalBlock(scope: !35, file: !3, line: 20, column: 9)
!46 = !DILocation(line: 20, column: 11, scope: !45)
!47 = !DILocation(line: 21, column: 11, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !3, line: 20, column: 20)
!49 = !DILocation(line: 22, column: 5, scope: !48)
!50 = !DILocation(line: 23, column: 5, scope: !35)
!51 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !52, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !38)
!52 = !DISubroutineType(types: !53)
!53 = !{!27}
!54 = !DILocalVariable(name: "t1", scope: !51, file: !3, line: 28, type: !55)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !56, line: 31, baseType: !57)
!56 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !58, line: 118, baseType: !59)
!58 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !58, line: 103, size: 65536, elements: !61)
!61 = !{!62, !64, !74}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !60, file: !58, line: 104, baseType: !63, size: 64)
!63 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !60, file: !58, line: 105, baseType: !65, size: 64, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !58, line: 57, size: 192, elements: !67)
!67 = !{!68, !72, !73}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !66, file: !58, line: 58, baseType: !69, size: 64)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!70 = !DISubroutineType(types: !71)
!71 = !{null, !5}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !66, file: !58, line: 59, baseType: !5, size: 64, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !66, file: !58, line: 60, baseType: !65, size: 64, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !60, file: !58, line: 106, baseType: !75, size: 65408, offset: 128)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 8176)
!78 = !DILocation(line: 28, column: 15, scope: !51)
!79 = !DILocalVariable(name: "t2", scope: !51, file: !3, line: 28, type: !55)
!80 = !DILocation(line: 28, column: 19, scope: !51)
!81 = !DILocation(line: 29, column: 5, scope: !51)
!82 = !DILocation(line: 30, column: 5, scope: !51)
!83 = !DILocation(line: 31, column: 18, scope: !51)
!84 = !DILocation(line: 31, column: 5, scope: !51)
!85 = !DILocation(line: 32, column: 18, scope: !51)
!86 = !DILocation(line: 32, column: 5, scope: !51)
!87 = !DILocation(line: 34, column: 12, scope: !51)
!88 = !DILocation(line: 34, column: 14, scope: !51)
!89 = !DILocation(line: 34, column: 5, scope: !51)
!90 = !DILocation(line: 35, column: 5, scope: !51)
