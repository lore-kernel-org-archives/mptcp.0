Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044072;
	b=rJvCzBbcn+0hhrU/ex+s/4BsPwgKfDGcc1r/hr90bw8TXIc5U+yJctoQz13hbIygNovG
	 +Mj5S956IUm+9gud+xcQe+Md/jfu8YE23FlIK/57W7EaXGdY19nuGe8qYshho25YEU3Vt
	 VN4E7VYwM0FMSsUV1uZquEBjbScWpYp5OFaErM3giTEi89nK78sdqCOH3ZqX0yRqZkRfl
	 +Mpd24gmgG5TYDCoCugdY5JHLzve1wAhfvjY5Fff+MwUA8b4jYQtC2ts3xf1qF+YKD+4T
	 Nx/8UaRXFUybWKHnHCG6woezLtiHCEENsYmdvxxV0/YZb667jyCLBnY3LDPJUMVo68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044072;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z+nbICpiG10DMm72S17H/fttoisKV8MuB18j7qkklPE=;
	b=39kgaJ+NsV/oBdE5ZIvx4bsILbFQHWwlMN4KakvWxXbAc4RCFCTzRe6c6KDDJEM2WgaU
	 tDdfi5EcyKjdkXvilArZn0i4AuAnPQDEpXriFIBJUYUKkhx9czjZqPRflywIPwJdQ5qdl
	 SrGBp9fE5k/imbo2LvV0ZcQ9rQDg5sjMHeEYsVv3KlmLRSyPAo7PLGv8jYrOW3QEmAnyh
	 2rXX1iosHneImRahqlAUL92qDYpSTwMtx6MiHN6fXeWWNNb6tzC51Oi/e+ms97qd8RYra
	 ZwE4hqIN1/lTXVbJq4zON6FOD+ThqUpF65zjKwirpfQii/oLs8H3G1JwBaF4wuWW7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCzrrjU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9090F606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCzrrjU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091D51F000D9;
	Wed, 23 Dec 2026 16:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044072;
	bh=z+nbICpiG10DMm72S17H/fttoisKV8MuB18j7qkklPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YCzrrjU1zbXiGRNxNL7aOZHs//V6/EnWHJA8+jwiAVoB9VHQbl7mOGmTTSSX97oJ4
	 2vQT7luVqBPgN4X14XBcE9qPd2vHISdm9/4nPvUDSBSjLm32dqY0P0v9/cQUcR3+Ca
	 qZ1Lamr9isRH6NeDf38w5UUzfi2ZbErQug/cotWEBcYaDZFjvG6vgT1XpxF/mptBLh
	 Z5fDMcclnRdLu6aDV3YqTJ30Jl4cc2veGLWogXJPSRJLOoWgrtFI8boDmLn5D5BnHt
	 LnxVRKnkllYEbshV6JdExPcdjwHo24gAgTfTKEq6trzjuIKj5I2CAp8/Zvmv3MigGS
	 tQ1tIkJeUCMgg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:29 +0100
Subject: [PATCH mptcp-net v2 06/16] mptcp: forbid fallback when queuing an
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-6-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3857; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=8++tO7pTIJPJ7igM6fWFmIJCV2AgB+rlcDVmPM3ZGWQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f87yfL9vVfaFhcozduarXlvAnHDvcopOTNee1pzND
 mtsfLgOdJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzkwHeG/5m8LSvagqsk8112
 JRm67RK9t+SRyNM/FtaR50xf1Zz6uZvhf8ldBb+bFX0T5oZeL0pdIZ8zyfQW+7mtp1v0ji5hOmf
 nxQwA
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

Note (Clashiko): the two other issues with the join list are fixed by
the next patches: "mptcp: keep mapping when flushing the join list", and
"mptcp: close the subflows from the join list" for the disconnect case.
---
 net/mptcp/protocol.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index e1f8da8fbf7f..7d9415937f7c 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4367,14 +4367,24 @@ bool mptcp_finish_join(struct sock *ssk)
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

