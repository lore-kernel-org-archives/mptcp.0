Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201494;
	b=Qdp//aAKQcN8ZEEnBDBv8FtnfpEhGvaOA2pxDhIohO2/4s8v8xGFe/YwsOpHKul2puVe
	 nXZfJ/GpVft8QMFGKZLHuue/hRdYyFd5kNOoK0fxP+FHDMUAfyPU50q8uvoVTPzlksRoU
	 zuNbkxQxsnWFoT6Pm4EDxrfaMfyzQ6dNcTQlzfbar/W/HLEWlkzk3xc+4Y8S62vBI62FN
	 v06ifN4GgsOPCa9K0qnMnkSCPPIv/x+0z5fNYpP2vP3LtZA3PWZ0+wD41wO/4avbf2YR9
	 wxtbGxq80GqdW+Q7+FZw8COhDYDi7vlqG0VXVOgYaFAYuk7jS3mIGTfP6fZTa3+Hx5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201494;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	b=ESztJAEoOQ9QVPl8+bFReXR6rC2s0+24QYi7D2WOisQxrBxMr6Do3drEJmfiyytwLpM0
	 LYCfnrKIsqAW2ddQNSZSLDLZ9QJ6ETplXe/Wf/NJiXRBhmqXhgTSB+G8h2B3HzuBDWVAp
	 quB31qA2FjjplNXN7tYmgsB0R1DlaTf8bE4It9sAzrmZ3JhHYCjP/S2h/+DWcteMhHLdV
	 8w1puaHpkfkgekoebCecnj+COy81BlLp443cu6u7hViNFAIeRAGdww/UiW573FsTfGG5Q
	 1TI9u4uTnQkWuyy2lD/a9qcOOJa9KXmfKHPWgN8nWy1TcfyNBygNPWc1eVgk3UxeUGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a174vI7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0C3606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a174vI7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0791F000DC;
	Fri, 25 Dec 2026 12:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201494;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a174vI7Qvy+MBSriuamiWA17EXxrrOkR/KZNWaQ8B9acis/ihq2fckE5VHF1ewY9H
	 4ORj8hj7gc7wJ9/9rjlPouCpGWXURhyNV7UeH5Ak9bjz2coX4wSk2hGs17lNXsQSCL
	 eGnAHR05dGpEzlALZZu7BufpK6B4ObTjED+VhKEnkCav35eTQ03ofA25iD25OHCUDr
	 etSiUcvWnI1Jt9OXaTSDvw70Z1KH6WIHtNDrQKPeTAFuZ0SJBxR400Rjy4DMJ4KrHl
	 JI35Q4vFh3HgKtKjiWJ9YoIQdDKG4fCLB6gGlwsp1qJcaM+Sr40EMfemU3QaiVM2Kj
	 DoXD6810nZ3sg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:15 +0100
Subject: [PATCH mptcp-net v3 11/19] mptcp: detach refused MP_JOIN subflows
 from the socket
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-11-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2759; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VxD8WbjDEAK3myBb5/d/jwwMPT2pMfi+CW1t4fHRGfY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1ElrC1G8afGSc82mWoISqnHKuo33u1PoVM1Rkjgixc
 /1IzzHqKGVhEONikBVTZJFui8yf+byKt8TLzwJmDisTyBAGLk4BmMjsv4wMB/eXvVLOEPPiXqmk
 uuSCzubSp+yX6iU+hc277FFzvJ+lmZHhCJPM2y7nIKuN/ioxbZMsV2yNkj4x+WvyA++4pvcO6in
 sAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the commit mentioned below, a passive MP_JOIN subflow added to the
join list, while the MPTCP socket is owned by the user, is attached to
this socket. If close() owns it, this subflow is not detached with the
other ones, then refused when flushing the list at the end of close():
it keeps pointing to the released socket, until the worker closes it.
Accessing this socket via this subflow in the meantime would be a
use-after-free.

To fix this, detach such subflows when they are refused.

This issue has been found by an AI code review agent (Sashiko), while
reviewing "mptcp: close the subflows from the join list", and confirmed
with a debug patch keeping the MPTCP socket locked in close(), and a
Packetdrill script: in the meantime, an MP_JOIN subflow is established,
while another subflow keeps the connection open. Without this patch,
the worker found this refused subflow still attached to the released
socket.

Fixes: e777a7fb06b1 ("mptcp: grafting MPJ subflow earlier")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: use RCU_INIT_POINTER(), and clearer comment. (Clashiko,
    Sashiko)
Since v4: new, for an issue spotted by Sashiko

Note (Clashiko): two other issues, not new, and without real impact, are
fixed by patches for mptcp-next: "mptcp: reset the inode of the subflows
on close" and "mptcp: graft subflows queued during accept()".
---
 net/mptcp/protocol.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index de1897928a2b..db4f31f8ffed 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1127,8 +1127,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		bool slow = lock_sock_fast(ssk);
 
 		list_move_tail(&subflow->node, &msk->conn_list);
-		if (!__mptcp_finish_join(msk, ssk))
+		if (!__mptcp_finish_join(msk, ssk)) {
+			/* if grafted when queued: not orphaned by close() */
+			write_lock_bh(&ssk->sk_callback_lock);
+			sk_set_socket(ssk, NULL);
+			RCU_INIT_POINTER(ssk->sk_wq, NULL);
+			write_unlock_bh(&ssk->sk_callback_lock);
 			mptcp_subflow_reset(ssk);
+		}
 		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
 			closed = true;
 		unlock_sock_fast(ssk, slow);
@@ -4395,9 +4401,7 @@ bool mptcp_finish_join(struct sock *ssk)
 			list_add_tail(&subflow->node, &msk->join_list);
 			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
 
-			/* In case of later failures, __mptcp_flush_join_list()
-			 * will properly orphan the ssk via mptcp_close_ssk().
-			 */
+			/* if refused, detached by __mptcp_flush_join_list() */
 			mptcp_sock_check_graft(parent, ssk);
 		}
 	}

-- 
2.55.0

