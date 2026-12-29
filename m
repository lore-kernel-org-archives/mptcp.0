Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586943;
	b=Obn5XXdx1G7FyWw37GzynOZKiH5iGdVQhzwww4ZT3h/ThnmsZHqKu4Iparm8/1Tyae5M
	 Dx3/wY4N+qDrak9PqpqbN5Cwt64Os+fvbo5R09fan5LYc4tLB9JPqQHKW/4dE9lsLpmUy
	 rbdK1agxilmtGGDK024P4lC6Kv7cLGeZYTSRKTefS5NJ2zkD4oCW7PTos+GyeBNFvl5pM
	 krUPXixgdWeD57ncacUqHv8yhb3HXfsdBStSXLysNOo8ppxieRCXiTerZFqzZtk7KiQ1p
	 AwA/KbkLPhQNZrYUM4sJmYs4SC0g0z8BfszW9E/W5fS7Cs7MktzNAP0do2+8istNCAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586943;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YnLb4T2ZehHQx9tZKokkq/eJAwDQUVbu+RGYLypmVDo=;
	b=aLvDHhMwqjiK/6BKN5EJ3JBc1Ba3xQZG81MDcBip1kqI2v2v4ZAnbK1P7mksLGsgw/6L
	 n8Su8/gv7ajmS68M2X2CR9ZRJA3rTPzaCkJO2wEmyv6MKZUerkQLEfQH/BsSNp7KIVIFr
	 F7+KB082h2Fe53xFGb8nhCIeQwrBwYodhdKxo5obvxdOwvOt7ARpCfNvxBqo+WhXNPIFP
	 r+Z3ZsbLM+rW942ZyDyr+wYtaNnmPaNfL1BQchIO4dMGNy5MtuXGZ7IDBY7vtwU2qjsuo
	 GxxaDPBiv9h9tKMdOMzDAmWjRc/0QUPjprxYq1PPwUSRYaiHFi4yVSJTbyPYb5jIOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqCOLQiY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 147F9606A68B;
	Tue, 29 Dec 2026 23:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqCOLQiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BAB81F000D9;
	Tue, 29 Dec 2026 23:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586942;
	bh=YnLb4T2ZehHQx9tZKokkq/eJAwDQUVbu+RGYLypmVDo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GqCOLQiYJcyQusLqaQlHST+2lQri7IGtlthw4hYp3UNSDcAqZwgm+ufyp7/iXCIZr
	 sHqR10VJfbbUWQnKgzYxZlf64qbvLX99QfeREVGmDqoyhuzu3imGjs7SNrjaBnSWUO
	 Ho3ymzcbep3l89uLs6oMdjoke7QPhcz/FNYOjo9oHFoIZ6NHg1AjvdhgbOCS/5Gzvr
	 BwVxqSvQY9FlOXq+eMDMi9wERIKvj8gmDEaYh1b8dxyjILviJ3W2syEJOQA79b2Wyi
	 IKreKEsGdiEnfmj40w30tMEAKV1iFyqC9ojvsYJdmOTTXBzmQOrwMnwPxrpb54zMFJ
	 X++BskDpf/I+A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:19 +0100
Subject: [PATCH net 11/11] mptcp: pm: tolerate extra_subflows reset on
 disconnect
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5241; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UrV84tz0yOx9+My6CbVQ6FpR8TZAMwvRtgPxeGMoWFw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnGSWHJE7LXj72LawaYXf4i7M/7Hq/eGjok1K1V5nf
 xzZEKRQ1lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRW38ZGc6pSX5mc1144kS3
 T9vuTfGZW+ec1xesSWh+UaymHPDMOYGR4YH1Z+6pE6xef/bnbZET9ExaetU9aemftqZHmWpfZ04
 RZAYA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

The WARN_ON_ONCE() guards added to the extra_subflows decrement sites
turn out to be reachable:

mptcp_pm_data_reset() zeroes the counters when the MPTCP socket is
disconnected, while a subflow can be accounted just before, without the
msk socket lock: an MP_JOIN in mptcp_finish_join(), or a subflow created
via Netlink with the userspace PM. If the socket gets disconnected
(AF_UNSPEC) in between, this subflow is refused, and
mptcp_pm_close_subflow() then finds the counter already at 0, firing
the warning. On panic_on_warn kernels, this causes a panic, which is
worse than the silent wrap the guards replaced.

Via Netlink, take the msk socket lock before accounting the subflow: the
counter is then also correct if the socket is reconnected in between.

This lock cannot be taken for an MP_JOIN: do not warn when the msk is
already in TCP_CLOSE, the state is set before the counters are cleared.
Still decrement a counter that is not at 0, as such a subflow can also
be accounted after the reset. Keep a clamp and a rate-limited pr_warn()
instead, to leave a trace of any imbalance we would still not know
about, and use the same helper with the userspace PM.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. The race has been reproduced with a debug patch
delaying a subflow creation via Netlink after its accounting, while the
MPTCP socket was being disconnected:

  WARNING: net/mptcp/protocol.h:1295 at __mptcp_subflow_connect+0x471/0x560, CPU#3: pm_nl_ctl/159

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Cc: stable@vger.kernel.org
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Suggested-by: Matthieu Baerts <matttbe@kernel.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: the Fixes tag is the expected one: before, a race with a
disconnect was only causing a wrong counter, without any warning.

Note: "mptcp: pm: take pm->lock in mptcp_pm_data_reset()" is going to be
sent to net-next later: the counters are reset without the PM lock, this
is not new.

Note: the counter can still be wrong by one after a disconnect and a
reconnection, both done while an MP_JOIN is being accounted then refused
in softirq: theoretical, and without real impact.

Note: "mptcp: pm: userspace: no cmd after a disconnect" and "mptcp: pm:
userspace: keep known addr on connect error" are going to be sent to
net-next later. They fix two other issues with the subflows created via
Netlink, not new: such a subflow could be created on the next connection
of a reused socket, and a known local address was removed when the
creation failed.

Note: "mptcp: pm: userspace: cap extra_subflows on Netlink subflow
creation" is going to be sent to -net later: the number of subflows
created via Netlink is still not limited, see the previous patch.
---
 net/mptcp/pm.c           |  8 ++------
 net/mptcp/pm_userspace.c |  3 ++-
 net/mptcp/protocol.h     | 10 ++++++++--
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 691c9e490a33..84cceb77de98 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -670,12 +670,8 @@ void mptcp_pm_subflow_check_next(struct mptcp_sock *msk,
 
 	update_subflows = subflow->request_join || subflow->mp_join;
 	if (mptcp_pm_is_userspace(msk)) {
-		if (update_subflows) {
-			spin_lock_bh(&pm->lock);
-			if (!WARN_ON_ONCE(pm->extra_subflows == 0))
-				pm->extra_subflows--;
-			spin_unlock_bh(&pm->lock);
-		}
+		if (update_subflows)
+			mptcp_pm_close_subflow(msk);
 		return;
 	}
 
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index fab16d953dbf..55e431b051a1 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	local.flags = entry.flags;
 	local.ifindex = entry.ifindex;
 
+	lock_sock(sk);
+
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
 	release_sock(sk);
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index d2af8dd0b723..40158d14f8c9 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1298,8 +1298,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 /* called under PM lock */
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
-	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
+	if (unlikely(msk->pm.extra_subflows == 0)) {
+		/* the counters might have been reset by a disconnect */
+		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
+			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+					    msk);
+		return;
+	}
+	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
 	    mptcp_pm_is_kernel(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }

-- 
2.55.0

