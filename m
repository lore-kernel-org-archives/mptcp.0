Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247128;
	b=Vs9TBNoi+g7MgW67PS9dEDAVhL6ZtLaAYpYN5PX8CRSAoAMjfL41ci5yTin/O54tTLFT
	 cxPgtNqI7UmeILwN1LySpub+TNsMJpFGglRAs4b6PqqYc1lQ9SpgcT/s9hP/7cG/gmcbv
	 NHx9S1rsiXhABqAlAcFqxiBjCO5iVIL9UeMU0Ho7qJfPr0EMlLXkzpCwpO3hrXChxl6Px
	 d/3cvrx+aVdMXYB8cd4SbJ4j5x2oNboRlP5Vsl46xFAI/YuNWFynk3TswyHEbvDnyo0xa
	 1PS+OvbpCpy2tidiAJFzC6Hr+7THnnZ9BoEbZCWf2BIE/kRXJgl+2Zrga6TplGSP/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247128;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B7o7765GxGpZo3pyFPBoSGUufF/DATDXK0sGMtCzTcM=;
	b=mAWIdD0fPVXW1uELBQSUBFGrZhMoPJz8+Y3UgFwuT8vLOVQaHSgs0rGzfvrOznPstlr5
	 uTQUgEMfADBnJwC96Vf2Gq7zQzZS3syzvUtb5IU7y0suvJ+7Vzhr0j43hULH89XNUMXkT
	 mXZy8knJ+rZwX7GSVj6+zonKJUGGmwSxeMDJGKDCSdsEfn445coul2AwChzviFaVy624h
	 AVvi7L91WNmKbqDjZXzNm96ezEOIIkqANw2WFCO0YT8VFbZhe4RjlZ8YXZ2QXjNI5LGnU
	 Nit7ltuaQ12b9ZOXSA94VAP9dkATjcTBq0tVPuK1wb/Eg8hGQ9iY/GVUlu+3EPkzd6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu3ihxxO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB90606A699;
	Wed,  2 Dec 2026 21:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu3ihxxO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99FF41F000C1;
	Wed,  2 Dec 2026 21:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247127;
	bh=B7o7765GxGpZo3pyFPBoSGUufF/DATDXK0sGMtCzTcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nu3ihxxO9grbjx+n78Qt2EOk4lqH7q1tKg7VdkdndKQ2vHMJWvyKmA5a9pgfwxNeK
	 xO/OGjNJA6RaWGPZ5T0DVtUCxgRPYkmG+CIV6dUa8MAQqakxV+6ZJsbQbCnE59p5Y0
	 hwJgFoM1FWxpWPzoNPSn8ipditq/XTJQRHaKxCrPbASRfrN27mz3ExpYlu+WrNfBHK
	 as1xahoBDM8bJJGKBSvmGJaWsvkXJFx5G82VxOoI+H8rwa9du44btWDKaz3ouxpxOc
	 mBt+em2QIJ059CaY/Z//aepKi8YzPriXLvttD9+/o5g3FHUo4OuqUWOdn4M1YQ7ERG
	 tP4xoAF+pVIxQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 02 Dec 2026 22:29:36 +0100
Subject: [PATCH net 6/9] mptcp: wake up blocked senders when no sf left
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
Message-Id: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-6-9f03efcb1a17@kernel.org>
References: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
In-Reply-To: <20261202-net-mptcp-misc-fixes-7-4-rc7-v1-0-9f03efcb1a17@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2383; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=awS2l3eeAl5ed2x/qT8QUOxMW9zmij6Xzpy5K4eQX30=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF+hzzl5X+ST1Yr7P54mOTtRVsH293chx9MXn+gvubT
 2qLu/2a0FHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCR6W8YGa5z+kd/bRY8IX7i
 +Xuu6Ou769V/Gp/YpWAmcHVWVPqBDQsYGR55Wb/hffFKp++70FUJDsHecv8ttYerdG+yX2u+z/g
 qmRkA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an MPTCP socket moves to TCP_CLOSE because its last subflow is
closed, after the close timeout or not, sk_shutdown was not updated, and
no error was set in most cases. A thread blocked in send() was then
never woken up for good.

Set SEND_SHUTDOWN in these cases: no more data can be sent. The blocked
send() then returns EPIPE, as a send() called after the close timeout
already does. Reporting another error first, e.g. ETIMEDOUT as TCP does
after a timeout, would change the behaviour seen by the applications:
this is left for net-next.

This was reported on GitHub, with a reproducer: the only subflow dies by
RTO, and send() was never woken up, while it returned ETIMEDOUT after a
few seconds with TCP. With this patch, send() returns EPIPE after the
subflow timeout (like TCP) and the close timeout (by default at 60
seconds). This is also validated with new Packetdrill tests, with the
close timeout, and with a reset received in CLOSE_WAIT. Without this
patch, send() stayed blocked in both cases:

  close_timeout_blocked_send.pkt:24: runtime error: exiting while a blocking system call is in progress
  close_wait_reset_blocked_send.pkt:25: runtime error: exiting while a blocking system call is in progress

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/648
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1f045348764a..e89ed0b1e421 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2756,6 +2756,8 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -3247,6 +3249,7 @@ static void mptcp_worker(struct work_struct *work)
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 

-- 
2.55.0

