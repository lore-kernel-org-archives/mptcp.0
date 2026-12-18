Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589088;
	b=4QN/QEY1Q9q6yrnOwzExiRkAibbHhh/GNP0CLGDKPWV5U54PFM/8JKZ1/Iq+8zfQNki2
	 t/QjPHC+XXdEpNiT7U2oPtTK/BAm0flZ2Vx/eqRYuXtTsHpZVVdoWHg9Rj0jDeeuOMTxB
	 jU9Jk5xi55VQBdQ6xb8AINr0d/HwkyyEPDydNJ07s6hiKg9MIugAXvAHreHN1Cjm1BfoV
	 MsgWECBlAsOxCy7WHALzAcNzvJ/oWp+Zh6qXDKa4h2ohqiouCXJgrRr0Cws7O8yWcYfLF
	 LKHfHAW5oc3JDK//mLqSS9GIgWU3AQ7GC7mnMqx+hWkFZbkffjfJoSZnvA7pdNOy2mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589088;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=8n9TKQRnpsMJOipgWCOf3q3EkMbP9b0aW+jiPGyYkwY=;
	b=qgdrXnhNwMZFR6qZzAlvn6uSMwRJbmUBb5wW06wAvJNTWzrMq5olfS5po8mVcpH0C3Ba
	 1zwVrtTGtlJkZBlRbp7Wga+rAMjlCuGRY5qkgjf29OpOh0HZcei+9TBpFvc1QLvgEHfgg
	 BSrxvyOoRnPAgpZngUotNC4s6iq3x7KmKuWu++ec0dOKRRK+ldOATtU32oXnlv9tB+bCz
	 jTNkXBYoWmVRjr+4VydvpXj20loj84HffZ5Pmu+Yp+tMN11pJbnO37FVi1zB3atZEg0Lk
	 9If8JktV384k8xL3ZjNtvROt2NzktWERsz9KyYLWvR61tNFnRugba38lPPtJE00QDRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xiJRmMV5;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28DE9606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 10:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28DE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xiJRmMV5
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=oKMUkV5TmhiSpZcIz6/NSEe3Mpl5SNMprNveVGfdfQ0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797589085; v=1; x=1798193885;
 b=xiJRmMV5musOHAXPPEu6ZCgloy8PxERwGaK9dMfRqu17baquX5L/rtfRYiMEDA3z0y5RFzSI
 WErS40FgWbGt0ZBzlXiuAj7Ce9C/xswdG6aLhVNchRHHzlivvaa7Nwp5uJjF2MumopAN55lf2an
 MF1NF0mJtUD058Ce4bHARA+o=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 90c0eeaf364c82ed;
	Fri, 18 Dec 2026 10:18:04 +0000
X-Mizu-Trace-ID: 90c0eeaf364c82ed
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 10:18:04 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: gang.yan@linux.dev
Message-ID: <1d9748e7e8a44c365de16234972b28698aaea143@linux.dev>
TLS-Required: No
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow
 context
To: "Matthew McKeever" <matthewmckeever767@gmail.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com>

December 18, 2026 at 3:45 AM, "Matthew McKeever" <matthewmckeever767@gmai=
l.com mailto:matthewmckeever767@gmail.com?to=3D%22Matthew%20McKeever%22%2=
0%3Cmatthewmckeever767%40gmail.com%3E > wrote:


>=20
>=20inet_diag holds a reference on the subflow socket and fills its reply
> outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
> calls subflow_get_info(), which looks the subflow context up through
> icsk_ulp_data under RCU.
>=20
>=20The subflow can be closed in between. tcp_cleanup_ulp() then calls
> subflow_ulp_release(), which releases the context with kfree_rcu() but
> leaves icsk_ulp_data pointing to it. If a grace period elapses before
> subflow_get_info() takes the RCU read lock, it reads the freed context
> and copies its content to the diag reply:
>=20
>=20 BUG: KASAN: slab-use-after-free in subflow_get_info+0x5ff/0x860
>  Read of size 1 at addr ffff888003cc9864 by task poc_mptcp_diag/84
>  Call Trace:
>  subflow_get_info+0x5ff/0x860
>  tcp_diag_get_aux+0x194/0x6e0
>  inet_sk_diag_fill+0xa65/0x16c0
>  sk_diag_fill+0xb8/0xf70
>  tcp_diag_dump+0x120e/0x19b0
>  __inet_diag_dump+0x15b/0x290
>  netlink_dump+0x491/0x11a0
>  Freed by task 0:
>  rcu_free_sheaf+0x1a/0xf0
>  rcu_core+0x549/0x17d0
>  Last potentially related work creation:
>  kvfree_call_rcu+0x1dc/0x390
>  subflow_ulp_release+0x2a8/0x330
>  tcp_cleanup_ulp+0x6f/0x130
>  tcp_v4_destroy_sock+0x10b/0x440
>  inet_csk_destroy_sock+0x15c/0x320
>  __tcp_close+0x9d2/0xdc0
>  __mptcp_close_ssk+0x372/0x1540
>=20
>=20icsk_ulp_data cannot simply be cleared when the context is released:
> the context of a listener is also used by the receive path under RCU,
> without the socket lock and without a NULL check.
>=20
>=20tcp_cleanup_ulp() resets icsk_ulp_ops right after having called
> ->release(), with the subflow socket lock held, and the other paths
> releasing the context either clear icsk_ulp_data or run after
> icsk_ulp_ops has been reset. subflow_get_info() already takes this
> lock, so check icsk_ulp_ops there: once the lock is held, a NULL
> icsk_ulp_ops means the context has been released and must not be
> dumped.
>=20
>=20Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspa=
ce")
> Cc: stable@vger.kernel.org
> Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Signed-off-by: Matthew McKeever <matthewmckeever767@gmail.com>
> ---
> Notes:
>  - Based on v7.4-rc7 (db76e4b3b62c).
>  - A previous version, sent privately, cleared icsk_ulp_data in the
>  release paths; it crashed in subflow_data_ready() when a listener
>  was closed. This version only touches the diag code.
>  - Tested with KASAN on rc7. To make the window observable, an
>  msleep(50) was added in tcp_diag_get_aux() between reading
>  icsk_ulp_ops and calling tcp_diag_put_ulp(), for the test only:
>  rc7 + msleep, 20s: 649 KASAN reports
>  rc7 + msleep + patch: 0 reports
>  rc7 + patch, no msleep: 0 reports, subflow info still dumped
>  rc7 + patch, listeners closed right after accept() while the
>  client adds subflows, with parallel diag dumps, 120s: no crash
>  (1.3M connections, 830k MP_JOIN SYN received)
>  - mptcp-upstream-virtme-docker, auto-normal, rc7 + patch: the MPTCP
>  selftests and KUnit tests pass.
>=20
>=20 net/mptcp/diag.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>=20
>=20diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
> index 70cf9ebce833..8edcaac0a680 100644
> --- a/net/mptcp/diag.c
> +++ b/net/mptcp/diag.c
> @@ -30,7 +30,10 @@ static int subflow_get_info(struct sock *sk, struct =
sk_buff *skb, bool net_admin
>  slow =3D lock_sock_fast(sk);
>  rcu_read_lock();
>  sf =3D rcu_dereference(inet_csk(sk)->icsk_ulp_data);
> - if (!sf) {
> + /* icsk_ulp_data is not always cleared when the context is released,
> + * but icsk_ulp_ops is, with the subflow lock held.
> + */

Hi, Matthew

Thanks for your patch.

I initially wondered whether this was a workaround, since it uses
icsk_ulp_ops to detect that the subflow context is no longer valid while
icsk_ulp_data may still point to it.

However, I found that clearing icsk_ulp_data directly is not
straightforward, because it is accessed by multiple MPTCP callback and
protocol paths, not all of which use the same RCU synchronization and
some of which assume that the context is always present.

Maybe a more general fix might require coordinating callback teardown, so=
cket
and BH locking, and context reclamation, I guess. And this would result i=
n
broader lifecycle changes and could be difficult to backport to stable.=
=20

Is=20my understanding is correct, or have you already tried this?

Thanks
Gang



> + if (!sf || !inet_csk(sk)->icsk_ulp_ops) {
>  err =3D 0;
>  goto nla_failure;
>  }
> --=20
>=202.43.0
>
