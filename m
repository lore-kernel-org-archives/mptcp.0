Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952474;
	b=T3Kl/2GCPBYsRUL+X/YuEyGEhWEBB9+TSgHPAx51L8bugpN2Sy2wGpHFW+4EG1l0rgSp
	 9TI6KNdeftnu4HeIhfF7EMmlG5jAGlaMUi24J0ugdG25Heb/vBkC7OcutZIasVHDU/isr
	 vRMeV9GAilNiXdKiAvqXLfHg0qUvUe/+OcBQl3+Rtq+nMNgD0hQZ2H4+mFmQzeERcjFNQ
	 ouEqK03uOS2/Fb6R/dcFwzy5CZvee4fEm22fe4Ll+pFKmmVYz75UgBv3yBRAhH9T+jkZU
	 NKdqQwJPZMgSIjayrlBWM6loxwiUawP1VHf4FkA5GucyuoPdRurPhpXgx02QO4IByUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952474;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=675fGu8amE6f216ciPlO+XPV/N9MVVt/YeZmj8xey+s=;
	b=nnopkJdQqd+UPTTF7/HCuiPaZdx50W6vF6EOK3L+0D4icvdEEbqu8Tish5oEKBcH1J7u
	 LpY+BJyJCc9hZnymI48TspDmJoVU5mkGc7msaKzLqgABgjNThlnqubvj338MsBBnTQzpA
	 0qMKaK5h2pY++YzbAEdtNt30UCeFBosGr/LKprRPqCC3fLMtOSWCcvwvPBsqNCrfEslFp
	 bBng7RrqibwDaELkAuxW9WXXfPMkNqKs91TUM3rs7WRKum30dJceBn6cALAd+g+bB3TOI
	 EpiSVHkYPD3tTu/K4xNNk09zN9YACxLPbfknzAqg8O3rDc2JlkgpFnlMKw32VvcPq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYvaoKu2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C11606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYvaoKu2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2709C1F000D9;
	Tue, 22 Dec 2026 15:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952474;
	bh=675fGu8amE6f216ciPlO+XPV/N9MVVt/YeZmj8xey+s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UYvaoKu2aS87Ak+MYKoHL/9YzWI3ERS4D5JQDFh1RTHD/3/2aqY/mv8bWUgw76K3j
	 uqXXQQkQ8nF2tCQu333Mwe56YkLwgmSpaYFlfiLnBHDfPvc5SEZ1w6Y0XIypawzvvB
	 mdrkvYQIDAr43YUoiIPVg/gnwmE05rh9IjcxGy9c0aGE39DeXeh7sIsWmRhAit20UQ
	 mGqPSzwaE/PQQnKP/c/sd5vs7Y480hyZm+AIjYttsbNbfc2Upl/Bk1sLhqVAUQ3sxR
	 y5iwOt9LT5ThpVEIfRs97D/Gaf9b6mJ6Jjzh3yy5Pwrr1+1zIellsFR+2CsUnzMf8h
	 Dr+I0SZQobiRA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:14 +0100
Subject: [PATCH mptcp-next mptcp-net v8 13/16] mptcp: pm: restrict
 in-kernel worker actions to this PM
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-13-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6PtrxCm+0r7FboFdXQbPKaLVJBl56D8cbVc2YM3x+9c=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp/iTnd4EORY+v8wl2Oh2IYvxxi0Bb+GfX1y7pCJx
 w3OOZvvdZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExk7w1Ghutzpj2w3Gb1PLrn
 RsTT5VMsnjhmxnlHSO3K3C091WsCqwHDb5bgz1wX/mbLSLLNOKzAftfg0rcpd91TLtWsDPj6aOW
 M9ywA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The in-kernel PM worker actions are only scheduled by the in-kernel PM:
no need to check them for the userspace PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled: a mismatch between pm_type and the path_manager, if their
sysctl are modified while a connection is being created: pre-existing,
needs root, and only for this connection, where the worker would then
only take the PM lock for nothing.
v3: use !mptcp_pm_is_userspace(), to handle WIP BPF MPTCP PM
v5: for mptcp-next, without Fixes tag: these bits are never set with the
    userspace PM, so not a fix. (Clashiko)
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index d94421739f56..41d2a4ab4708 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1175,7 +1175,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
 		pm->status &= ~BIT(MPTCP_PM_RM_ADDR_RECEIVED);
 		mptcp_pm_rm_addr_recv(msk);
 	}
-	__mptcp_pm_kernel_worker(msk);
+
+	if (!mptcp_pm_is_userspace(msk))
+		__mptcp_pm_kernel_worker(msk);
 
 	spin_unlock_bh(&msk->pm.lock);
 }

-- 
2.55.0

