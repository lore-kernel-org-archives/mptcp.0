Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656601;
	b=C5mW+imlyaJ7azkFyuFkGBFkBlJPh0+g60UXXMr6SgSGj6xkeT9gfcqE/sD33F/yuZSI
	 4VW+JHVrLd9vbLhfnO8JpirYbZ1y481cH/RUaghZ7TPxWTu9nvwkruW1Bij6X0wsquuva
	 3VWY5na61HKp8cyW+WzFM4esrL/D0gu3xpR4cy4d9OoxhGUg/Ky84jPDKpNoczSdi47iQ
	 b3WGnDc9+n8eWfzXjfDZhrp/J3ACH64wpdGtY91hNA06BDEWFehplmJk6JgDokVjUkxWs
	 P1c/JDa9DKWjZNXhFofFNzVSgTYG3hhxOLApMBO52KUAL7cDwxk23ZhskIGNuH8rF/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656601;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EnsAjtgB4xoP6zc5g4Kjw79qhcnNfW2BzM/kMtZp8ik=;
	b=LJodIqWpt0cxfs50AjINuYCEy7isQabX5U9r0AXZCVKEhtIYX16JBJnZ+oTwS9O2sb7J
	 iw+mJSozs3aK/XTB9xvfgozn6o4135h1FKe7OULi5jTlSslshgmQgCMK4nk2TRP3oNes1
	 95KlmTDh2s90N88l5xGklNLxP4SFls5YZcXvvhKvP/8oHTcqBsGtq/RQcdgVWyLyZFU7C
	 wliOBQ+LNR/UfA+8qgojTV1GMbl/i64fRi9e6XSyZNcbXwF2ZgpPmbx6UXrhtTwjzlaum
	 1LRSyGnXJcQPMA6SfQu8YU8LczlN++khLWWrm0cQ4HvPYiVVh9TXfFW5hWjvMAsK2tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQU1NH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73487606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQU1NH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8081F000DB;
	Wed, 30 Dec 2026 18:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656601;
	bh=EnsAjtgB4xoP6zc5g4Kjw79qhcnNfW2BzM/kMtZp8ik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZjQU1NH0TyfaCD6XdzVVYJSfyIXrCV93Zrvze40KmjfcplqsrFLY8WtWp2sn/g8Cv
	 Qn+n08d/4zxAg2IjHimjUi+LBkqfowjbaQUKkMTesC0PFlmmtb/jrI9l+bumzwLcNS
	 ratPqEVevHAQoJIvkzmTrY/zIWL47Y06PIqlF+X+YqAMqIeGPkeaJWmURqS+DawQOW
	 lCOZCSrPi8T25CHHd0WNubGlMPTFWEq9doxYThefhhAYRMGaZPX/ic2xHBRverf7nH
	 Q9OvqRNIfT0P/Qv5Q+N/fhskusevPH71r5WyMj9c44c5XnDg+h3SuCzhS2tv9e2iV4
	 z7b09su/YoXig==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:39 +0100
Subject: [PATCH mptcp-net v11 06/21] mptcp: pm: ignore closed subflows when
 removing addr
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-6-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1948; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=R2d1KbxJ8JilzrlCsJZkxEUfg8huF5xAmEOueUrl8RI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgzwNVoem6Nq+9VrapMd0KtgnYuPk9w9Lsq5WnhY0e
 3g8O/hkRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETWFjIyHLlyN0Rl0nWzz+Lc
 M5fJOljJnnu1M/DljIvL9L1zSnZHiDH8T0mvfT5tVeMTAfHZfTNW8AkGHPtRl3lqnrOlyqn5dRn
 ruAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When removing an address that has not been announced, an RM_ADDR is only
sent if a subflow is using this address. But the initial subflow stays
in the list once closed, and it keeps its source address if its socket,
or the listening one, is bound to it: an RM_ADDR was then queued for a
closed subflow.

If all the subflows are closed, this RM_ADDR stays pending until the
next one. If the other peer creates it to the same address, it has the
same ID: it was then directly closed because of this old RM_ADDR.

Skip the closed subflows: they no longer use this address.

This issue has been found by an AI code review agent (Clashiko) with the
userspace PM. It can also be reproduced with the in-kernel one, by
removing the endpoint linked to the initial subflow once this one has
been reset, with a listening socket bound to this address.

Note for the backports: in v6.12, this helper is has_subflow_saddr(), in
pm_kernel.c, and in v6.6 and older, lookup_subflow_by_saddr(), in
pm_netlink.c.

Fixes: b29fcfb54cd7 ("mptcp: full disconnect implementation")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v11: new. It avoids a regression with the next patch and the userspace
     PM: the removal of the ID0 was refused without any subflow using it.
---
 net/mptcp/pm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 98eeaa3c5e6a..e67fe5d9b63e 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -124,6 +124,10 @@ bool mptcp_pm_has_subflow_saddr(const struct mptcp_sock *msk,
 	mptcp_for_each_subflow(msk, subflow) {
 		skc = (struct sock_common *)mptcp_subflow_tcp_sock(subflow);
 
+		/* The initial subflow stays in the list once closed */
+		if (inet_sk_state_load((struct sock *)skc) == TCP_CLOSE)
+			continue;
+
 		mptcp_local_address(skc, &cur);
 		if (mptcp_addresses_equal(&cur, saddr, saddr->port))
 			return true;

-- 
2.55.0

