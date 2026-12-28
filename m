Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485991;
	b=s8jXQhDjiaJUfKNZ4vEgfAyH2j9IGLtT6okZhB1ZOoM4Bp4s4FgV82yIYJ8FLC+kzVDL
	 pPbt2XjPeaIePhUqRXF1Dsmit5529nuPWqqqW1NAFCsx7EZDKZ5LBW4Z3SkdI4kpDWh4V
	 OZ2bIb1eEMpSYavCSZfVDGXvArPlMmgJ9LTN6ptMW8NbaZyo06mGpo9/NbOdoQ+3AVLum
	 09j55j2fBGW9UmA6RH/UsP+1+yXZERZbLNMmP5KJJWxPuESajjcxoZlkNZX0Aak2/asBi
	 nNaWPCPm2CZGp9t9Ksg9EklHFCOWJgfcYi2ry324R1rObdZCJQTC9f1A2gwiWfB2oOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485991;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z+nbICpiG10DMm72S17H/fttoisKV8MuB18j7qkklPE=;
	b=NyDT1TyltAdlS8MM43BZDPNXgbxaXaKjXgKzvlDTL6lY26lh7Hdh4G/RnkFaDO7Xvztf
	 rO5+lPPq4UVKxNI4mox2E2JR/Um9cHrIyaYhgHqC6hGvHi0zjTA9mlv/7YugkPZE6mYZs
	 8U/+VF1X+aKda7zCVukAO9vGKjChOw0I3876pBmk2IQUegAgYFnK+yI2vNnvMraOA5dWl
	 idoGxWLeMDQY7IBVO3wt/iws5Gbqi1lZllGmTUo3ww+bAP1QeQGb+Y4wAnTp/hbnT836b
	 /T0J6vhqK1vnODhZBaFvj8ZIQBN8NEygKo0+XsNZBAmgnBgMNIumNuSjNnGTkeYK9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EAhd/M7U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCD4606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAhd/M7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB241F000DC;
	Mon, 28 Dec 2026 19:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485991;
	bh=z+nbICpiG10DMm72S17H/fttoisKV8MuB18j7qkklPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EAhd/M7UmyXpNdA+4I1bgtKtt02+R5HW2BVMPAAA2aCkRt66JimMXJ8wzHCYP0evv
	 Jz8Fiz83jmLqa0BSCOzLzsVIU0cHV/+9XHpod9btkyiAs4XiFe9OJbggYS0q7/IO7M
	 xbsP5zsyGWC4/EqxR3yGnMWDhW5qAi0cqP/DfmlfK2kPH5fe+lFMmQX7dUdFg2z0Fh
	 UMDErbFPi6LOtooM2zTx7lEehJvBecBnJtPIoBhV4Kya6bjZkQMwzFw6gDxugopWKE
	 tAKJkq3tKPR3jYMAGV9REmurZMEsl20J7ONsrRnxFLsi8NR82lrTfEE7CUmWmF902D
	 Q8Q9jGDb7YrtA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:49 +0100
Subject: [PATCH mptcp-net v4 07/19] mptcp: forbid fallback when queuing an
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-7-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3857; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=8++tO7pTIJPJ7igM6fWFmIJCV2AgB+rlcDVmPM3ZGWQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl/LeRCTG9SypPsQr9qhv7MzDlWfkPjiHhjYJTHfo
 kq2TfxZRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwER29zH8dw5zdj157/bNFPd5
 6rqbNzqeiZ7lFRAWkDBhZoFY+vdIUUaG6c2OW08sfZTiudtjxmpL0ct+/wMvTKt59Vnv66SIZ5G
 17AA=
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

