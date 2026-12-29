Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586921;
	b=ofkM8/GDDTk5i6nSq0sF23Xobk0lwt8B0wGu6uEuI/H7CXcXoQ63oOxiN/tMuPgObCaQ
	 DL8iJAw+fE3e9C4Mu9J+V6s5CYDOKfhDWHHSOpUTTd8/Cn5RIxIzRAXHdEBhhPl7txVZ7
	 DnfWOEesw9/4vqf+QtUDXi4buySEO/zK4kEABCyYlUcOTCJ7Ouwdn7gexKXwpgRPHiN9k
	 QvNDhnVmL/27aiPY58RicCal3BA04SlThlnDmlSNoIeK+f2KNodr6tovy2ghT2SKQq1eo
	 L9LiKJfi1azSLikwFK4VBi7vFHjzNLP72fvbeK7PuRok77B0d/l0dRkqTyxjcg9vUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586921;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lNGTT5wnO4P0OxWYNcBfDHUFdXxFXLeFp4EaQwAbdyo=;
	b=UamZiZU1w+YpjsRRjGDaE/wOho73+GZzmdoGD3IbV+nEwHD/SHGIcxOxWLBWHiJRbz5d
	 1c/XW6Y4ViGq2Tsj6Iwu6G9yvcR0AXOrQBpJothK8RFT2IsczMhCScbmKaUAlaUW41NdK
	 KoM4sDsOjoPQGvdZplygo4zujhk8pOqOrcvNe4fzBvJl4vQwxR3v3g/6/B2zVRUUvSX7V
	 w/lbqBmFBFfxEC0DZBMD90vms0xI1MZPw2HaHD98rd43RBfjGsyPyMAHeMr08fo96o/45
	 DRXPVA1dkC1mGs8Cvs81Vsm8GYlpDwZhiBwX2ZJBuXLS1t5LfWGbqC/c2Re0hdHVDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4QsOw1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C007B606A31F;
	Tue, 29 Dec 2026 23:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4QsOw1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2431F000DC;
	Tue, 29 Dec 2026 23:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586921;
	bh=lNGTT5wnO4P0OxWYNcBfDHUFdXxFXLeFp4EaQwAbdyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l4QsOw1cS0mBHja6sheYczHD9oHJk0AVCX4CtSFByS6/lj1b2SE1vEfSQPjMmX00g
	 M9w+RoXDbn8hDOlamXfEtRTMUaJf4y8ucPQKVLidSXR0DPvOb3P3o7vUcw4lZDxPFP
	 QpDUpSW2UQMCsRxG5pJgOvQfJrhWPvr0dZZ81KcBO+misy2ydy/vT9F+jTFB8txCX/
	 yMukNk3YA9nZ9STA1Ze2Q0rHM7tL187rS1hp34sONjVtuq2zamSYDk0JHU1P03KhsL
	 XhH2dJilAW2X0h5qBSnOKPUFdwv7VzLeJ0MqDXi8h3SpldEshRle8ekJc5Rj8WVMXD
	 fnZcthM4rpWvA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:11 +0100
Subject: [PATCH net 03/11] mptcp: forbid fallback when queuing an MP_JOIN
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-3-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3816; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=dRlK7XYl8tUwrmlC4E9QGYqY4tFG6104Q/2I3O41HFw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnETXrKxy9Nv5OSXinvNdY989mQv/vU2cF7bfRO/8z
 PSfjRnnO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACayt5bhF3OR/63Ct/IV3iIL
 LVU9k8ySBe1SRLddfneihv390l/X4hkZvu28riMWEf2zQSnrZeaid6IWX+yu/HhjrcS1d1bqO/0
 sRgA=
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
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: if an MP_JOIN is refused while a disconnect resets the PM
counters, a warning can still be triggered when decrementing
extra_subflows. This is fixed by "mptcp: pm: tolerate extra_subflows
reset on disconnect", later in this series.

Note: two other issues with the join list are fixed by the next patches:
"mptcp: keep mapping when flushing the join list", and "mptcp: close the
subflows from the join list" for the disconnect case.
---
 net/mptcp/protocol.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 47860d6ac74d..ee6710348ab0 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4299,14 +4299,24 @@ bool mptcp_finish_join(struct sock *ssk)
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

