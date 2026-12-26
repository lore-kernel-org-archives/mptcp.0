Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247539;
	b=Cga5Yi26egyjVQRCzTizLxXzD9mnnV072jcah4ZDFxSAnPbPn2UZ7ZuAPqnkjUtY1EcT
	 EkEKdxSqZ/y87YNeyCVGbh7p0X5nmmtso7Yvc9VkI65e1jdrdQgi9IjpifAmESD+1Oz0Y
	 P0Hfoi7KvoXOqCBZ8xe/Fju0oQzmNcsudAIaFGyxuZc3E7WE20CiDKq4LKYPOCoHW7ZEW
	 2Teggw3MMLOq6SgSz1SfmpD7IZ33rFlJpBRLxhxf9PKG+JtwgeISukMbcznXUwMA/ZN1Z
	 WhhHB1aHXhajFIL24kYbwuWMPqyX2FLt9haWnqj6ebopN+wZCnklfT7aq7Fs7rdzkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3pjSOWeVNKcMV6x952Z7dmLYpmBZoxTTx4nuVDfLAPI=;
	b=W9y/+hMnABimGwx+9Va+3qEc7e0/vHz8CPbyJ+URfEA84nxqayLVwnFOmHo3En7yQ3h4
	 QtZhHqSo4hpMQ05cfEwv4K+KMvPiCI51FljWw3wD7qM+2dqSPzU7fYoMHNIXiCfW/UXXM
	 Vl/nI9rz/1y8bqdVE9K6zOWGdGBEkhJomxVdkTrb7K7EATcTv/OLHAbisku/35xxxP2nb
	 wT3p/yGHmuSIXyYPkB3bkTAViCD6dOvgYwc0PPPJK0f3S/PO7gNsD2b1uFprs6ffSd+QY
	 Qx37mPr82ZL4IR3yRjcpM9lBmHP39Vh8WV5xe4vg+7MdiSJDT05ozpbmnh4fmaBCSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSQSbgqt;
	arc=none smtp.remote-ip=74.125.229.131
Received: from mail-dl2-f3.google.com (mail-dl2-f3.google.com [74.125.229.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA8F606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gSQSbgqt
Received: by mail-dl2-f3.google.com with SMTP id a92af1059eb24-1521c45a248so2406040c88.0
        for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 17:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247538; x=1798852338; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pjSOWeVNKcMV6x952Z7dmLYpmBZoxTTx4nuVDfLAPI=;
        b=gSQSbgqt0hz533/M/ICzAOrCPAWoispzbuB2H4EEuJEDrjsW4exNX+8cU4qLUF7ZCq
         6E7xps8r4NPoK2d2TpRe9JyIaFF4IhmJuJqXm8256SK4DdTUbvBsavIzNFNQrhy68ncA
         9+eJahzjH7P0I+txsKMzXMies/4UX3NaUeGxktPXBPXTNiW5CMMytLttXdcuu+UPASws
         yP1L5VklpT1bh0hDVRPiKyk1WjJRl83M/2D9NrCEqw2YsJNNZa657V75TYwU1+A/dhfF
         eEIrtR8Wlp0ATVjm6+GglSBfWMxIXeb8krRqJ854cWUJagqNloyBFIDh6iXRM8q1rJH9
         z8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247538; x=1798852338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pjSOWeVNKcMV6x952Z7dmLYpmBZoxTTx4nuVDfLAPI=;
        b=Yo7sgrBTms7W9wc7q97HZYjj7O+7+3Yyx2ba7COcw7D6FFtzrsROgyS00qBNEOebvK
         kSdG2AD/arcxDyOxiMtiuB4D1NHl2ffUO4yHI33B7AP+UEvw7G1Npo7GW0Pdre2NMY6P
         0GUScZz84erKcdqSj5bUqjAYkRTxVPGgbS/iumP7d2ZnnP6gVE1CbCMG89echLPsA6qh
         wgagDMw8dHN0fU9KNSO1htHUiQyx8qrRoAIOmfIXjuHWXBHu/JjhEib95h59ifF05goh
         M7fR20M54t0aOElpUA+ZClPPdBl+WzZtzVM/l2DDgDfpl31/yd0jAARqNCkzxzj5+r5e
         p2lw==
X-Gm-Message-State: AB4q+uF1upfUAFd/1XuQKEmYDS7h2RwrvF5jeACX1RX3iinGrwpzD8OC
	+5TdmOluK5otvKLueevShaTiD8mdgxYXHsOKwgbQUF19BuPhRslpIJZxEzN+nbfcn+4=
X-Gm-Gg: AZFdTZfrBx9uUznWgh64fj11GvzQ5M2V5P+f9HDF3JcGx+K8ToMDRuD+o59SolNlJmx
	qRhDTz4KrkPdDEHQ2VicUp6AQdW5cOFRIIR1T0uO6D4ojCagcfeKkwV+gsbEADPzYvYsMFQ8hrb
	6FvtvzeNHYXP2yDU4Pcgtwpcy+z14FoYiKzVOAp9pIoaDvrusM9RzHhY6VTorlEKNArlDXG95vC
	DiH1KVbIJnMnsSOhML1iDbXulVx/Q5Lv8Ws4oUYQJA0fByjiXb5HfrWuhX0W1AOKb0YF7QB4Tmb
	X3KPw6Pq+Qx5ESdsmPgGS2tvcNBvuX0lR42il/bt5qFa0a8hdSSqX2qOHHuzxNZufNym2GIVlst
	sIh9efpDr5Ltcw5l0D7JrJICkn+u/uAJn0i5ftFKWKUG4S5ef/SdhH+yirTB1owEtO6qQ7gz2T8
	vLUyjfI9sgAgw9NMHxqireFJjL4hHHKoA7/ze6nfsjXK9Wr7j/16UExBKKS23VxPDYTiFr9v4dL
	jVt9gQ/qE5HKKHtncWz/wXDeCZeEqA3MfX0qUiHvDuvVzpbh+38ZnEMmbzeaSrpkZ2Ewlawyt1b
	L8NuGs39zhEOOgRxq7p64m/NCql2pfUOr/yhmaV3Asg5ozreAwPHI501VbCAzGBQ8/J4ecD7qvD
	35x7FUQVeSZ/AUcyKE8UY0LRdtNx4Jf5rlG+FzCinrvvODnJfy981ew2TA/8Q+gf662JKCp+0f2
	xLOUus4ZLpC6AOOses4Nw=
X-Received: by 2002:a05:701a:695d:10b0:1c8:1442:3cbc with SMTP id a92af1059eb24-1c9b7db2855mr13824840c88.15.1798247538016;
        Fri, 25 Dec 2026 17:12:18 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm62379674c88.7.2026.12.25.17.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:12:17 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: mptcp@lists.linux.dev
Cc: dennylin0707@gmail.com
Subject: [PATCH mptcp-next] mptcp: apply cgroup sock_create settings to the first subflow
Date: Sat, 26 Dec 2026 01:12:00 +0000
Message-ID: <20261226011200.12888-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"ip vrf exec" attaches a BPF_CGROUP_INET_SOCK_CREATE program that binds
each new AF_INET and AF_INET6 socket to the VRF device. Such a program
can also set the mark and the priority. It is not run for kernel sockets,
so with MPTCP it only changes the MPTCP socket, and not the first
subflow, created later with sock_create_kern(). Nothing fixes this up
afterwards, unless an option like SO_KEEPALIVE was set before: the
options are copied only if setsockopt_seq differs, and it starts at 0 on
both sides.

A process without any privilege, started with "ip vrf exec red", can then
use IPPROTO_MPTCP to connect to a host that is not reachable from this
VRF. And by default, an MPTCP listener on the wildcard address started
there accepts connections from the default VRF instead of its own. Go
servers are affected: Go listens with MPTCP by default since version
1.24.

When a subflow is created, copy the three fields that such a program can
write directly. The device of additional subflows is still the one given
by the path manager.

Note for the backports: from v5.9 to v6.3, the first subflow is created
before the program runs, so a different fix is needed.

Fixes: 2303f994b3e1 ("mptcp: Associate MPTCP context with TCP socket")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/mptcp/subflow.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..170e5519bcc6 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1907,6 +1907,10 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
 	/* the newly created socket has to be in the same cgroup as its parent */
 	mptcp_attach_cgroup(sk, sf->sk);
 
+	sf->sk->sk_bound_dev_if = sk->sk_bound_dev_if;
+	sf->sk->sk_priority = sk->sk_priority;
+	sf->sk->sk_mark = sk->sk_mark;
+
 	/* kernel sockets do not by default acquire net ref, but TCP timer
 	 * needs it.
 	 * Update ns_tracker to current stack trace and refcounted tracker.

base-commit: 98cc8313f2131f88c7e959e9d276a3ef4993be0f
-- 
2.43.0

