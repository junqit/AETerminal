//
//  AEStorageInterface.swift
//  AECloudStorage
//
//  Created on 2026/09/08.
//

import Foundation

/// 存储初始化代理（storage 内部初始化完成后的回调，不含文件操作）
public protocol StorageDelegate: AnyObject {

    /// storage 内部初始化（鉴权）完成
    /// - Parameter storage: 完成初始化的 storage
    func storageDidFinishInitialization(_ storage: AEStorageInterface)
}

/// 存储接口（provider 协议；baseDir 沙盒，具体 storage 实现各操作）
public protocol AEStorageInterface: AnyObject {

    /// 唯一标识
    var uid: String { get }

    /// provider 名称
    var name: String { get }

    /// 根目录（沙盒）
    var baseDir: String { get }

    /// 是否已加载（鉴权/初始化完成）
    var isLoaded: Bool { get }

    /// 初始化代理（鉴权完成后回调）
    var delegate: StorageDelegate? { get set }

    /// 首次鉴权/初始化校验（刷新 token、标记 isLoaded）
    /// - Returns: 是否鉴权成功
    func verify() async -> Bool

    /// 上传本地文件到远端
    /// - Parameters:
    ///   - localPath: 本地文件路径
    ///   - remotePath: 远端路径（相对 baseDir）
    /// - Returns: provider 原始响应
    func upload(localPath: String, remotePath: String) async throws -> [String: Any]

    /// 下载远端文件到本地
    /// - Parameters:
    ///   - remotePath: 远端路径
    ///   - localPath: 本地保存路径
    /// - Returns: 本地保存路径
    func download(remotePath: String, localPath: String) async throws -> String

    /// 列出远端目录文件
    /// - Parameter remoteDir: 远端目录
    /// - Returns: 文件节点列表
    func listFiles(remoteDir: String) async throws -> [AECloudFile]

    /// 创建远端目录
    func mkdir(remotePath: String) async throws -> [String: Any]
}
