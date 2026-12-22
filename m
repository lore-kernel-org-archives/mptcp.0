Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943346;
	b=24EfMG3Lo8w9mfAjOCzYGyROCl4DWbEjR1aRy5AgVKIMN490G2V+jk+p864CM3sa3VTx
	 I0PdH4Xsk3LlYUnPG4UrKi5xxktmSZglQwZscGq/hMSwYmOxOTAHz3f0OXmPVOOy90DdU
	 B8Q0qfP4YnDPYATuC3auzcAvNeKTelPy+YYRyiFBS0SJxw5pMS4pNv9Tc5Bg79wTfz27z
	 C8me6K1mekjmO+4N+Va699LBfNiDEEMZ8ObuqgQzpd9qcj6rmNXg5dbSPWyAKA9ZkMLB8
	 uYVtnVd9MlJ99KhsO7h6sCNtlcWNt2XMNLBCHtIpAdAPqaQaofO38wlAE3KkrzReghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943346;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NKf11t30VvNZ8lyHZ9/tjO8vG8PUVIjSR3LOqfCJsKI=;
	b=RQ3vl++of10EI+wJ7A5+R3P2ea3Eyn7M8DEtFOM3yfPBIhX/hPlarpQGvsNJvhpqSk/+
	 jGq946B4YBSlOJTIxqnjj63QaJMiq3PZahG8DhtMtWeSeKWefn8ZO2kpVLVQ7w2qQ01WJ
	 sU9S+V/Iemg59Vy6LtEXv8YNg+X0Sx+z2oge+VYC7tYWvFjKXzCJQIUZfhnjbST5t+c+r
	 UKxT85yGjtMUEbJleMBmv/i7i0DOHsamT/zzDjHR5n1u1r+222rInFD72KRNbf549JuM6
	 nazbuJAuiKpbJEgW5yhTRCELkcxqDa+aiXxaxS8FeKz/p9nTiHCGykUYVO1dZE1xTJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMcVHcr4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45783606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMcVHcr4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C4F1F000D9;
	Tue, 22 Dec 2026 12:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943345;
	bh=NKf11t30VvNZ8lyHZ9/tjO8vG8PUVIjSR3LOqfCJsKI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JMcVHcr4JN8hwsFJQwe586+kpKIsI+wYNcBBkk5obvhhG9LodDZ7QfJEh3KpJ/pEe
	 CixZ8d8YgVPZqmG9PqLHR4lmED/oR33n7UiMnMvMEp/bf26BafRPuiHkOaf+FHr2FU
	 XdvPjMIQT1RNDGxqwwZSTATgmqDKIBC92WD1UXwk4EIOV4wXmNAdI00TYx6KnOEtBc
	 KTx8QtdDPKwyq8WxCZ9sqmn/toBpv5DKUUHF2cTARiTRxyxFTXcMkgn+9LarAQ0Xd9
	 rrnfhVxd5MIr2S8zfdpcQ6XemPuTuFP/2iV1y/v/7v/nThkhepFrCZZX3GJcGmTnUO
	 dXVZ+OVYLpzmg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:32 +0100
Subject: [PATCH mptcp-net 05/13] mptcp: forbid fallback when queuing an
 MP_JOIN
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-5-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3637; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=R1zvqfuYlXTpE816cymw/LtHtR/hmE9jIEYJD0afXAc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CpTTb4WnTI7cyWZ0MGbtvwXH7W78mRWp8EavR98sc
 +6hbYnLOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbCZ8bwP0Noz/+F0lzbYuad
 2GKhfe6RVHnQpvtmt4ImTpb3uLKc4yIjw/HpMYHstSsPuHXZHrPWec1xocbxpmO8h2QTS1r7/SO
 P2AE=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A fallback to TCP, or an MP_FAIL without reset, is only possible on the
initial subflow, and if no MP_JOIN subflow has been established. But if
a passive one gets established while the MPTCP socket is owned by the
user, the fallback is only forbidden when this socket is released.

In between, data can be received on this MP_JOIN subflow: without DSS,
the connection falls back to TCP because of it, and with a bad checksum,
a warning is triggered. A peer can then try to trigger it on purpose:

  WARNING: net/mptcp/subflow.c:1422 at mptcp_subflow_data_available+0xffe/0x1030, CPU#3: packetdrill/252
  Call Trace:
   <TASK>
   subflow_data_ready (net/mptcp/subflow.c:1637)
   tcp_data_queue (net/ipv4/tcp_input.c:5791)
   tcp_rcv_established (net/ipv4/tcp_input.c:6982)
   tcp_v4_do_rcv (net/ipv4/tcp_ipv4.c:1903)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2310)
   (...)

To fix this, forbid the fallback when queuing this subflow, as it was
done before the commit mentioned below. Also reject it at that time if
it would be rejected when the socket is released, e.g. after an MP_FAIL
on the initial subflow, or if the socket is being closed.

This issue has been found by AI code review agents, while reviewing
other patches, and confirmed with a debug patch keeping the MPTCP socket
locked in recvmsg(), and Packetdrill scripts: in the meantime, an
MP_JOIN subflow is established, and data with a bad checksum is received
on it, causing the warning above, or data without DSS. Without this
patch, the subflow was then not reset:

  mpj_join_list_no_dss.pkt:30: error handling packet: live packet field tcp_rst: expected: 1 (0x1) vs actual: 0 (0x0)

Note for the backports: before commit e777a7fb06b1 ("mptcp: grafting MPJ
subflow earlier"), in v6.19, mptcp_sock_check_graft() was not called
here: do not add this call.

Fixes: 55b47ca7d808 ("mptcp: fix active subflow finalization")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue found by review agents

Note: if an MP_JOIN is refused while a disconnect resets the PM
counters, a warning can still be triggered when decrementing
extra_subflows. This is fixed by "mptcp: pm: tolerate extra_subflows
reset on disconnect", later in this series.
---
 net/mptcp/protocol.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index e5b25cdd8e59..38e17fbc1bd9 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4361,14 +4361,24 @@ bool mptcp_finish_join(struct sock *ssk)
 			mptcp_sock_check_graft(parent, ssk);
 		}
 	} else {
-		sock_hold(ssk);
-		list_add_tail(&subflow->node, &msk->join_list);
-		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
+		/* its data can be received before flushing the join list */
+		spin_lock_bh(&msk->fallback_lock);
+		ret = inet_sk_state_load(parent) == TCP_ESTABLISHED &&
+		      msk->allow_subflows;
+		if (ret)
+			msk->allow_infinite_fallback = false;
+		spin_unlock_bh(&msk->fallback_lock);
 
-		/* In case of later failures, __mptcp_flush_join_list() will
-		 * properly orphan the ssk via mptcp_close_ssk().
-		 */
-		mptcp_sock_check_graft(parent, ssk);
+		if (ret) {
+			sock_hold(ssk);
+			list_add_tail(&subflow->node, &msk->join_list);
+			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
+
+			/* In case of later failures, __mptcp_flush_join_list()
+			 * will properly orphan the ssk via mptcp_close_ssk().
+			 */
+			mptcp_sock_check_graft(parent, ssk);
+		}
 	}
 	mptcp_data_unlock(parent);
 

-- 
2.55.0

