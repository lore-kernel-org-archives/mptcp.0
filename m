Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023983;
	b=B1ZPII4oiLYDFcHeyx1g4t7TqzTq4PDu3HJmn18a7STH4mrKzWZU+FiZgaI4HocCrP1V
	 p34ezOrLDB6WP7cqDJM1nHv9rQvZQl6+KPX8YFvVrYu4QVF9o2CU9vrwiQXrAHlh2bPyX
	 Z9gC0PhYBQe+0+XLEg5MPdvOvajsuXX4yqNQYEY0PVtymIK+emuVFg2rKkQ8T8vKKBQ2G
	 M/xIhD++33Otri5F7g4Hmq8vvF2h9iA5PXKrbr/pQJTHrft02MBjolxa+N7/rzUArnYYL
	 IBTlEpMbDwKzIBwwYlepyPyI22NrhxEl0HZld1zDzNyskmZ+KAGPNWXnmi9ca54JbOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023983;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j8EGtdS+kpW3K+/4mv4LiiB6YoD+HM+XjmhKqjH5q+I=;
	b=Au8ioenlOv9Z3VoRmj181rhwm1Y/SE7DVDBHZNy35df95za3v0Wf5DHG0jQcqNIDz5Pw
	 /nMcxglE7kuZAtuNg7Vdj1zBbXKggCcp+znAC2ZvX6xIwWcYdqOZOmoUwV+h0ac8Lu7++
	 1Lp6xtNSRKdJ5m2Agi6gTtCP4fJNeRoobNyU/xvxdPvJuZkWkBXVupdse4tAdmL21qnV0
	 z0X9jswM0LHZy2oyVvX9mULt5xu8NryXttnb/6MJ0SVBXJHx6BVYHnFRjUt3+U3Pwctml
	 qJku6fckrem2F/ndXOUPUoMP+gbLgSFoPBJcV2q/L97cFWTAPFTIhyzMA0o1+GX3Xjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfLh7rOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD8F606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfLh7rOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7298D1F000DB;
	Wed, 23 Dec 2026 11:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023983;
	bh=j8EGtdS+kpW3K+/4mv4LiiB6YoD+HM+XjmhKqjH5q+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kfLh7rOez3qYWnVaHZWuRcl24DhY72SPQ5Ch8mIiAWwFxtUqLDW/IHz+uJRxjnsli
	 vmlQWTq7df28tcfMGGDvr62BOo4y3I9lGIqmk9bTOLKSd00sbeThOB1oRyAHc+JJAo
	 n0IJm1tKhuWF5kg7vXyQ6YF9w0LrSSij4clT14W2K2+/6Cg7tV+NZCACYUr46guTfx
	 vyffjcc5Rxthuf9hpfHp+RzqtGMy3h3Ay6btCBW4dcTWQLd6R+rqiaefWtxAP1vALN
	 ZFoTnggxOoV8RR6MGc8aNTWjPQUSebq0UzbDaPJ3bnnrfXd7ZD5x4hYnNA5SkzRROA
	 gsNaFvUkiz62w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:21 +0100
Subject: [PATCH mptcp-net mptcp-next v7 1/9] mptcp: pm: kernel: no endp
 used before fully estab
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-1-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2826; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=4B3x789vvo4JXElcmQ65d4rnh9cgNeYDzEYxW6Jk/e4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V6vu9HA5du9GxPP8Cza7Lxz8y3S39qee0wovzVjJu
 YZx/Kd/dpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExkiibD/+iXAlbz3ytMnXxk
 OtPm4+v4yj593JKYoKXEfyvP57bFtnuMDIcU3QoDTyuUP5+6RP2d5O0/69XdesN2zjzyf8FabzP
 TV9wA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An ADD_ADDR can be received out of order before the connection is fully
established, e.g. when the previous data packet from the peer has been
lost. In this case, the in-kernel PM cannot create new subflows, but it
was still marking some endpoints as used before trying: the 'subflow'
ones in the C-flag case, or when they are also 'laminar'. They were then
no longer used as expected for this connection, e.g. when receiving
another ADD_ADDR in the C-flag case.

Only send the ADD_ADDR echo in this case: no subflows can be created at
this point. The endpoints are looked at later, once the connection is
fully established. The same goes for half-closed connections, where
marking the endpoints as used was only visible in
mptcpi_local_addr_used, except that the endpoint linked to the initial
subflow is still looked at: an MP_PRIO might have to be sent.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch skipping the connections not fully established when
removing endpoints. It has been reproduced with Packetdrill in the
C-flag case: no MP_JOIN was sent after receiving another ADD_ADDR, and
'local_addr_used:1' was reported by ss on a half-closed connection.

Note for the backports: in v6.12 and older, there is a conflict, because
mptcp_mpc_endpoint_setup() is not called here, and the ACK is sent with
mptcp_pm_nl_addr_send_ack(). Only the second check is then needed: it
can simply be added right after this call, in pm_netlink.c in v6.6 and
older.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -net.

v7:
 - Still look at the endpoint linked to the initial subflow, e.g. to
   send an MP_PRIO: later if not fully established yet, or directly if
   half-closed. (Clashiko)
v6:
 - Also skip half-closed connections. (Clashiko)
 - Comment: drop "yet": now also used after a fallback. (Clashiko)
---
 net/mptcp/pm_kernel.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 5aa085009ecd..939225eb8aed 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -695,8 +695,19 @@ static void mptcp_pm_nl_add_addr_received(struct mptcp_sock *msk)
 	remote = msk->pm.remote;
 	mptcp_pm_announce_addr(msk, &remote, true);
 	mptcp_pm_addr_send_ack(msk);
+
+	/* Not fully established: endpoints checked later, once it is */
+	if (!READ_ONCE(msk->fully_established)) {
+		WRITE_ONCE(msk->pm.work_pending, true);
+		return;
+	}
+
 	mptcp_mpc_endpoint_setup(msk);
 
+	/* No subflows can be created: don't mark endpoints as used */
+	if (!mptcp_is_fully_established(sk))
+		return;
+
 	if (has_subflow_daddr(msk, &remote))
 		return;
 

-- 
2.55.0

