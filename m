Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819379;
	b=1RjLJNbu55kIqgD8arOLifu6lCEYIoSb4R2LfeMRM1haUojUK4TSWFgp6I3h24EZoeT7
	 yZZFTo1sgeWTY9qEucroBSH3HJhcA0fq0uteVHZtCo3Lgg6/zSmB6hfBWhOJDVu9wr1pn
	 Pv8FD05EhnrZ1cdX5F+UNbV9HzdFnyAYqVuQSd+TBz7SKUUYjVcw/MOg5zq6CcGgIcOs9
	 PdOwrv630jsUlmlToaHr+yx5oKpH0D+qLq3j51jeIVgp+GjatFxgGccEuI5tPcG2yq8Em
	 8y6YRufI+afpry9w5csTXKX3xRwc8sbS50EokfnReplTSaO7orx830LX5k+FrBIH5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819379;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BwNkMD8huqB6ncjhm/8pwsyQKgYLhRrtCm8a4SHdxtY=;
	b=vTxmPq42GiykYbyhZh/Rxreowa5R34SiPQBXAhbIBfa+gI2T6eY84kgQqFmI6JnL+zP/
	 qMx65qo9HrlZry62/qC4mZyj5qrQ+MQnCndvthcd7BLr1IbSKzFo0D5VXgOP8BqgyG4Ox
	 /+kDkdEbQheXkFbJQ1I/6RKAwIIQQAMWWEKjEsx2yJUsg5Ynk5fxL5EWYzoYdMRivOpsO
	 jbQ3sqN8CKt7YzQzER3lfWUt8qBbRy0KT0+m3CW8gkKLTLtxS7vMGeaRxGRflgqESo2sp
	 RT3917K460BeS2UYeGKnyD/fqbIMlvcr7UopjyJ3of6v3JBh08V43/ZhydjB8IuDE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCSCZRlp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E7E606A32F;
	Wed,  9 Dec 2026 12:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCSCZRlp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F9B1F00936;
	Wed,  9 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819378;
	bh=BwNkMD8huqB6ncjhm/8pwsyQKgYLhRrtCm8a4SHdxtY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dCSCZRlp+FEMzmZhYbWt1qF2+V3GbLMAvw75Y878IEvAP1sBGu3WxPyVlMbnweI14
	 oLw/KuiSSupmhfco4AdgEryco0VrDJjhHARwYPXaAO1RyTO+azGljfNXK9VPeerUZB
	 ljxtvQv2bUJOWZ6EztYQrox5BD0nFItrOmFLZ5AHacbfp0Pl5M3FETqm8z7Ahr+LmX
	 WL3PcY8KTNYQLwtsT2yg0xPGP51Kl3+qOl2tUdrsiAgRMpu2zgvdiLaKkwf7BmDqr4
	 3Rj9D+VrypqjPTk+8bKmK5/9kbsQcdCb5kGCPrOflhuURtJENtq3WgrsrnzmkbKnLP
	 07XzS5A5go/EA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 09 Dec 2026 13:28:51 +0100
Subject: [PATCH net 5/9] mptcp: close a subflow reset for a bad mapping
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
Message-Id: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-5-60e7d20d3bb6@kernel.org>
References: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
In-Reply-To: <20261209-net-mptcp-misc-fixes-7-4-rc8-v1-0-60e7d20d3bb6@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2836; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=H8m7sLFB3dWFLFuLrhSXHgKfzgEC2/z0wvoQHIErJFc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIlPWfLeqbvk/Uzff5/inHN3ccJZSnbClZar/qTGt613
 qbc2P1pRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQ2RDEyPNO+PeUxl2lwxKmN
 q1n2B72X7lqd8O/csww+e7mzHzf+WcTwT08jrd85fuPZ+MI/XydOa5xmGOFjUtozh2/d14+m0Sw
 BPAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Chris Mason <mason@kernel.org>

An MPTCP socket can stay in the ESTABLISHED state after MPTCP has reset
its only subflow because of data with no valid mapping, and recv() and
send() then block with no error.

If data arrives with no valid mapping and a fallback to TCP is not
possible, subflow_check_data_avail() resets the subflow: it moves the
TCP socket to TCP_CLOSE with tcp_set_state() and sends a RST. The MPTCP
worker then has to close the subflow in __mptcp_close_subflow(), and
closing the last subflow starts a timer that moves the MPTCP socket to
TCP_CLOSE. But the worker only calls that function if the bit
MPTCP_WORK_CLOSE_SUBFLOW is set, and this reset neither sets the bit nor
schedules the worker.

The fix used here is to call subflow_sched_work_if_closed() after the
reset, which sets the bit and schedules the worker. This also covers
the reset done after a bad checksum, when MP_FAIL cannot be used.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
and with a new Packetdrill test: data without DSS while the fallback is
not possible, here because of out-of-order data at the MPTCP level.
Without this patch, the subflow was reset, but the MPTCP socket stayed
established, with no subflow: read() returned EAGAIN and send() timed
out, for good:

  dss_drop_ooo_reset_server.pkt:30: runtime error in read call: Expected errno 107 (Transport endpoint is not connected) but got 11 (Resource temporarily unavailable)

Fixes: 40947e13997a ("mptcp: schedule worker when subflow is closed")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Add a Fixes tag. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/subflow.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 7e0534d91f0e..973024a1ff4d 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1503,8 +1503,8 @@ static bool subflow_check_data_avail(struct sock *ssk)
 		}
 
 		if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
@@ -1519,6 +1519,7 @@ static bool subflow_check_data_avail(struct sock *ssk)
 				sk_eat_skb(ssk, skb);
 			mptcp_send_active_reset_reason(ssk);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}

-- 
2.55.0

