Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656611;
	b=NuoFEMgoOayORGTQejZi7bzyCcyIK4VnGYuco5r8VzCGJPaLKXwxSazhp5VR5QlXvvwz
	 TWs/9M/rPNzf3p8zp7DPEKP1jk+h+8usyFB4QKqTWy/MzXrFa6z89ZVMBoKkZXdVwneyT
	 91WZIMfO7Ly885RFiYpKfxH46gEAHqzYA8aG9bmrZtpq76f9w/Sl+Z8ddnDu+DC5R3V3I
	 z2G8N4XrfOZEiNwdQGecdwFa1m3PpSKQsQ2Vv2QY3pdw1lIMqOKUVLhMFNSuF6bQPI/OJ
	 oJSuWMNtFOlF3vwgMZS3BPZwWWCySua9ZAT6KAcIzqPsYle9jxz4Dg6Dcs5kZ2tDdfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656611;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q/2+Fk5hTEFF5CKVQOZg3ugyuPW6fklGS+Rv5sVYEus=;
	b=NC9sNbJrT4H5ARWvoz0RsDBEr5HzBPyOpralmknc3Wd06XOeYn96X3Sgib9X2C3Fcper
	 JXM9X5x2YgrmYDKjYVZPbt4AyNNBaaET+1Q47Ejt7KDqlNqJ5fZaoxo7lMgTwNn8RDhPh
	 zEZJzr8w3RDUEmuYuy6KIKe10ko14NV/blz3pAdbw1DRYmDfauSSz2nV7qtpo+2ATomqv
	 SMFU62eICMqRrA7f2+KYWy1JQpEAaWyPNsi4IeeRwIdarvqOjOuKCrF0Pu6NZss6b9/j9
	 xK+siYRlG332QhYe7eMaxVGlH3bhNgX4VTCnEQXONVk2LfihJXIgnob5FvENLPePRKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZSRN4jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DA0606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZSRN4jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEBE71F000DA;
	Wed, 30 Dec 2026 18:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656611;
	bh=Q/2+Fk5hTEFF5CKVQOZg3ugyuPW6fklGS+Rv5sVYEus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fZSRN4jf7g10L6TbrPDNnysVl49y5QQCXLxp8e9sNHBKd33VhbIHpoECHUPvjklN2
	 EQ7qFbKw2hnvZd5A2YBfZE6vupDTNFtQ7fU1SblzjPAb6GkC1WyEU2x8BZSVqtZGUc
	 c1IDqzdBhMi/pDiNzYiMFK0b8P8G3/dF/D/uqPGKeEnp3IWRTdZMXYqf2EnZqw+MY7
	 Xi6bEKvRuNZ4NgEmKLw+OlIwFJuOdtAGAPvYwtanoovfhwaDI3WAqbfeElrsgrtTIt
	 3uQ2XVvdm7VEtRPwIb66DLWxgHYm4S8z3fXoBNCVdlisiZKN17/O1RFo7sWKpcO4jc
	 osae/g2mvp93Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:51 +0100
Subject: [PATCH mptcp-next mptcp-net v11 18/21] mptcp: pm: restrict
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-18-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=B77xkBgFTDQA4XWUyw7MZ466FzA3ggluWZSH5e7L3ac=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgwL3u98sDFNd/yv8lbJSa4sUT8ItxzNSjZqLioMbz
 ASt/sh1lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATOREHcN/n/5z392ZzXUuJdjW
 r1eItHkz9UeJ0eKrZ7NWcZx+L/5xCiPDflXGzn3VjMIsc5p/ZExeqxforhcopabMYqy8d+Xqtyd
 5AA==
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
index f146d1887328..0c81d3bd8767 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1168,7 +1168,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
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

