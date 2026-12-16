Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421205;
	b=tzjAPbwxw4nk36AMPr7H9STB6jEMOS9/4SyEE3TXWt8vrCSxxSel80ZTV4TA8RWT0KU/
	 lkgnquTOyCnl+X58kSAdVLfyzv1JvD6uFJtFbu/xWmVWoLXMC6pXKRCcUxr5M6xdrphYy
	 HW2BYVqO4R4Lab+21HYP4+0Huw/nQxh6sinOPeqPDpGSWh5VExFX5dxhaXUSiXGlX2cjf
	 IHuMlVXVLhJT9WQzjcNmm0T3/jYwZUzbD38et0UhkFT1JHwQ+efdINJ3VE2KRMEsvuExY
	 eIBN58TLLtpSsGFoQt2NQqra658JzW3FDEsO1vFhXnZfmDgv2aA3ccv1jIfozAt0vRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421205;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+i/ARyFDF5Y/rr2L8ryzemZFd6M7rtWpZzNmfxH3avk=;
	b=3BUUHDfImgaSnqLy3UABZ3WUMhzKH4En8kDPw/RfJomWD7W4ki1aeydow5bie65WWvH1
	 7CjAwbu7WfLoq/PeYyhhDkgyffqaujrVWJaxO7tOFLd1sLvbEAWia8VdMJFNf/PHzGCig
	 jEQRV1D9LJDHnawNQBY2hBV46fD5gLYnvdI/RVUhS857ozg/YJT3k8jSQkRvmOteG5xMz
	 XdnW3+oO7//r7QLPYRiPCpj71/G6EzeM4DjzkMX9PZGFnVJU43oOxeMbZW/h/CA9HDxzU
	 6vl122MrJ+N0dWXamIpkUemNqNuzMdhZyWzOxvaj5n2+35LzfrUCDQ9SIY3cSplSZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duUZ16sQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6077606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duUZ16sQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AEA1F01568;
	Wed, 16 Dec 2026 11:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421205;
	bh=+i/ARyFDF5Y/rr2L8ryzemZFd6M7rtWpZzNmfxH3avk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=duUZ16sQObSrlb1k07mhhbq3JqDN3LzTXJjBpJoUycUSp2X/Vb1Hutz4JQVaDcXuA
	 swBK1FBG3Kkq4vEQTrBJXOF/GYSWv0AgIBa3n+z0jjKKhvrvcVBUcIZLb2DBaVZ/g5
	 bB+GWOXYjvDSklEYG68KO7ooiQjZhQQZbfCzwJb3AfgrSkgGNJxPVNY/WEdkdt31HN
	 AFgSCHRF/F5A8OPpu1XuX/5d7w/ip/n4PQcp9VzAKJq9QE9laGh8fnCMmCIk8qAuMH
	 vLTO1AMGNEbm3THNYVneoo5blF3nYp+8HfsJ9vhcvcKxJleUbBBxHCpbQ+jOfWwCsl
	 9FKgWP7k4qzVA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:47 +0100
Subject: [PATCH mptcp-next mptcp-net v5 09/12] mptcp: pm: restrict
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-9-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1085; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=QiaDOE8inBA/bQ6+sWdEAy/XbnPj3LxLhgCqs1bKXRk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKrrN/Zo6ZoVfm7R+zS9PNYevLnNOxUjZOUuavv17P
 lHt09VjHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZq8TI0PktujDV4nKfYnO/
 wfMm3+fCEbXJEe8bqq9OT+PUC+g+ysgw+2Xzgv+yUv+i5zyY6nZ8k8JKq3cWSx5mBTz9mVpqvaS
 QDwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The in-kernel PM worker actions are only scheduled by the in-kernel PM:
no need to check them for the userspace PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled: a mismatch between pm_type and the path_manager, if their
sysctl are modified while a connection is being created: pre-existing,
needs root, and only for this connection.
v3: use !mptcp_pm_is_userspace(), to handle WIP BPF MPTCP PM
v5: for mptcp-next, without Fixes tag: these bits are never set with the
    userspace PM, so not a fix. (Clashiko)
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index da92e8add689..a2597a101db1 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1174,7 +1174,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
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

