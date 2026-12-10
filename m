Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872888;
	b=iEOofVUPhCqZq9vxk2rC0mxgDLyFfr3+jdJj7FT/rAIZpDY5GfAmgzmDZEloElu/hRuT
	 qRgC83/UvMazLZYBflNJy6KaJseHgIJq+rKIEe1X4kqCIuuScTK5oTLBx4CtDDY4vldFp
	 dj3spE4XcMuc6po9dC2ByiK2S+hbSYbMCm4koYCTm8S0gwcKoNeABuU9dqRWfDCiaEmNz
	 AcGeUBDSt6KQhhCRDM5CAcO6YtjngPCOM+LNLnkWQ7NE0Uo01tsREWoN9BqX0lEC4L4mD
	 p6Nkxg5wh4gb4AePxylniUyXbMeuQTEtXKWbvxidH6vjTIm84TVF0mWZbYWGUqbSmnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872888;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GQml7MtGeaD3S/zbNfOq/RUfAIHQd4knz8Euk6Y18yA=;
	b=e4ZZG8BPNafJi93DWKeuDsRircgcxsBBmEMu5KdRZgy7HInO7RuTjbO+lCQjV4/HAWHt
	 Q+9UTZQenZlTkG/mPGzzPK4giSo5j6cNNbtfLg8EGY7LyuoIVLjKCH+5q8+/DIgrv8syt
	 7HFHPeAttOPEZQ4xDlB/ywwlO51/eLIWPUC7Ne8wqdc/EZLqNWk3nKZOBgJ8sTLs51E4w
	 q+fe+JD+sR52B+yY7XyV6jjYlwsWC/OnF4rK3oWbGDiVGaByWH1RJj9aujZIPCJXPgzCL
	 vqzX3p6RRp0z0n6omjQJc5zSbJNID+zY1SXpOfwlyMZOcrWLWIdRm+ruf05rfbgQQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cz4DknQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ABC606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cz4DknQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D4CA1F00A11
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872888;
	bh=GQml7MtGeaD3S/zbNfOq/RUfAIHQd4knz8Euk6Y18yA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Cz4DknQNK+MEXlTznhu6spCXLxr3FpWPM3+UFv66DrDGm039fg/j41xy0oiFJEfZO
	 sCkOQbReR4Hl9yFU3wp8J3zxgoRgVbraOntA5BYCuut1tVpkeujPeI7kYHX4de60Zu
	 4xAS5VU5mYmwqmbaa/3Ii/rgCeweBpFz5omacL2jaxYCWd0Aq+bXS3TeuOSEj2Axx+
	 /c/61cMuBPxRbbCghnT458TvvDPcL8EpZ6+vhxsukpNgDq+YdWLCbhcVFWU2wdlbhq
	 2kXvPBd0d/ypQm1HFyF/hjX0jwQYQGpo/kkhF64RLuqeCAHiCMVT0SU5mjMwHTpW5J
	 ktaonpP817qIQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 14/14] selftests: mptcp: sockopt: check RECVERR errqueue
Date: Thu, 10 Dec 2026 11:21:07 +0800
Message-ID: <fc64e68932706e4f3991b6dc129684431eb66aed.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

Extend mptcp_sockopt with ICMP error queue checks. The script adds an
nft rule in the sandbox namespace to reject SYNs to port 12345 with
ICMP instead of the usual TCP reset.

For each address family the client connects to the rejected port with
IP_RECVERR/IPV6_RECVERR enabled and verifies the sock_extended_err
records: ee_errno, ee_origin, ee_type, ee_code, the cmsg level/type and
the offender family. It drains records from retransmitted SYNs and
expects EAGAIN afterwards. With RECVERR disabled the queue must stay
empty. The IPv6 run also covers a v4-mapped address, which reports
SO_EE_ORIGIN_ICMP.

Kernels without RECVERR or without ICMP errqueue forwarding skip the
check unless SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 .../selftests/net/mptcp/mptcp_sockopt.c       | 148 ++++++++++++++++++
 .../selftests/net/mptcp/mptcp_sockopt.sh      |   6 +
 2 files changed, 154 insertions(+)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
index b8158a1198eb..0ace088116e2 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.c
@@ -16,6 +16,7 @@
 #include <strings.h>
 #include <time.h>
 #include <unistd.h>
+#include <poll.h>
 
 #include <sys/socket.h>
 #include <sys/types.h>
@@ -23,9 +24,12 @@
 
 #include <netdb.h>
 #include <netinet/in.h>
+#include <netinet/ip_icmp.h>
+#include <netinet/icmp6.h>
 
 #include <linux/tcp.h>
 #include <linux/compiler.h>
+#include <linux/errqueue.h>
 
 static int pf = AF_INET;
 
@@ -833,6 +837,149 @@ static void test_ip_recverr_sockopt(int fd)
 		xerror("IP(V6)_RECVERR off mismatch val=%d len=%u", val, s);
 }
 
+#define RECVERR_REJECT_PORT "12345"
+
+static int check_ee_record(int fd, int origin)
+{
+	union {
+		struct cmsghdr align;
+		char buf[CMSG_SPACE(sizeof(struct sock_extended_err) +
+				    sizeof(struct sockaddr_in6))];
+	} control;
+	struct sockaddr_storage name;
+	unsigned char data[128];
+	struct iovec iov = { .iov_base = data, .iov_len = sizeof(data) };
+	struct msghdr msg = {
+		.msg_name = &name,
+		.msg_namelen = sizeof(name),
+		.msg_iov = &iov,
+		.msg_iovlen = 1,
+		.msg_control = control.buf,
+		.msg_controllen = sizeof(control),
+	};
+	int cmsg_type = pf == AF_INET6 ? IPV6_RECVERR : IP_RECVERR;
+	int cmsg_level = pf == AF_INET6 ? SOL_IPV6 : SOL_IP;
+	bool icmp6 = origin == SO_EE_ORIGIN_ICMP6;
+	struct sock_extended_err *ee;
+	struct cmsghdr *cm;
+	int r;
+
+	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
+	if (r < 0) {
+		if (errno == EAGAIN)
+			return -1;
+		die_perror("recvmsg MSG_ERRQUEUE");
+	}
+	if (msg.msg_flags != MSG_ERRQUEUE)
+		xerror("errqueue msg flags %x", msg.msg_flags);
+	if (msg.msg_namelen != (pf == AF_INET6 ? sizeof(struct sockaddr_in6) :
+					       sizeof(struct sockaddr_in)))
+		xerror("errqueue name len %u", msg.msg_namelen);
+
+	cm = CMSG_FIRSTHDR(&msg);
+	if (!cm)
+		xerror("errqueue: no cmsg");
+	if (cm->cmsg_level != cmsg_level || cm->cmsg_type != cmsg_type)
+		xerror("errqueue cmsg level %d type %d",
+		       cm->cmsg_level, cm->cmsg_type);
+	if (cm->cmsg_len < CMSG_LEN(sizeof(*ee) + msg.msg_namelen))
+		xerror("errqueue cmsg len %zu", cm->cmsg_len);
+
+	ee = (void *)CMSG_DATA(cm);
+	if (ee->ee_errno != ECONNREFUSED)
+		xerror("ee_errno %d", ee->ee_errno);
+	if (ee->ee_origin != origin)
+		xerror("ee_origin %d", ee->ee_origin);
+	if (ee->ee_type != (icmp6 ? ICMP6_DST_UNREACH : ICMP_DEST_UNREACH))
+		xerror("ee_type %d", ee->ee_type);
+	if (ee->ee_code != (icmp6 ? ICMP6_DST_UNREACH_NOPORT :
+				    ICMP_PORT_UNREACH))
+		xerror("ee_code %d", ee->ee_code);
+	if (SO_EE_OFFENDER(ee)->sa_family != pf)
+		xerror("offender family %d", SO_EE_OFFENDER(ee)->sa_family);
+
+	return 0;
+}
+
+static void test_recverr_errqueue_one(const char *addr, int origin)
+{
+	int level = origin == SO_EE_ORIGIN_ICMP6 ? SOL_IPV6 : SOL_IP;
+	int optname = origin == SO_EE_ORIGIN_ICMP6 ? IPV6_RECVERR : IP_RECVERR;
+	struct addrinfo hints = {
+		.ai_family = pf,
+		.ai_socktype = SOCK_STREAM,
+		.ai_flags = AI_NUMERICHOST | AI_NUMERICSERV,
+	};
+	struct addrinfo *ai;
+	struct pollfd pfd;
+	struct msghdr msg = {};
+	int fd, one = 1, r;
+
+	xgetaddrinfo(addr, RECVERR_REJECT_PORT, &hints, &ai);
+
+	fd = socket(pf, SOCK_STREAM, IPPROTO_MPTCP);
+	if (fd < 0)
+		die_perror("socket MPTCP");
+
+	r = connect(fd, ai->ai_addr, ai->ai_addrlen);
+	if (r != -1 || errno != ECONNREFUSED)
+		xerror("rejected connect: r=%d errno=%d", r, errno);
+	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
+	if (r != -1 || errno != EAGAIN)
+		xerror("errqueue not empty with RECVERR off, r=%d errno=%d",
+		       r, errno);
+	close(fd);
+
+	fd = socket(pf, SOCK_STREAM, IPPROTO_MPTCP);
+	if (fd < 0)
+		die_perror("socket MPTCP");
+
+	r = setsockopt(fd, level, optname, &one, sizeof(one));
+	if (r) {
+		if (errno == EOPNOTSUPP && !expect_all_features()) {
+			fprintf(stderr, "IP(V6)_RECVERR not supported, SKIP\n");
+			goto out;
+		}
+		die_perror("setsockopt IP(V6)_RECVERR");
+	}
+
+	r = connect(fd, ai->ai_addr, ai->ai_addrlen);
+	if (r != -1 || errno != ECONNREFUSED)
+		xerror("rejected connect: r=%d errno=%d", r, errno);
+
+	if (check_ee_record(fd, origin)) {
+		if (!expect_all_features()) {
+			fprintf(stderr, "ICMP errqueue not supported, SKIP\n");
+			goto out;
+		}
+		xerror("no ICMP error record after rejected connect");
+	}
+
+	pfd.fd = fd;
+	pfd.events = 0;
+	while (poll(&pfd, 1, 0) == 1 && (pfd.revents & POLLERR)) {
+		if (check_ee_record(fd, origin))
+			break;
+	}
+	r = recvmsg(fd, &msg, MSG_ERRQUEUE | MSG_DONTWAIT);
+	if (r != -1 || errno != EAGAIN)
+		xerror("errqueue not drained, r=%d errno=%d", r, errno);
+
+out:
+	close(fd);
+	freeaddrinfo(ai);
+}
+
+static void test_ip_recverr_errqueue(void)
+{
+	test_recverr_errqueue_one(pf == AF_INET ? "127.0.0.1" : "::1",
+				  pf == AF_INET ? SO_EE_ORIGIN_ICMP :
+						  SO_EE_ORIGIN_ICMP6);
+	if (pf == AF_INET6)
+		test_recverr_errqueue_one("::ffff:127.0.0.1",
+					  SO_EE_ORIGIN_ICMP);
+}
+
 static int client(int pipefd)
 {
 	int fd = -1;
@@ -852,6 +999,7 @@ static int client(int pipefd)
 
 	test_ip_tos_sockopt(fd);
 	test_ip_recverr_sockopt(fd);
+	test_ip_recverr_errqueue();
 
 	connect_one_server(fd, pipefd);
 
diff --git a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh b/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
index ef2738720e24..719ce0894faa 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_sockopt.sh
@@ -70,6 +70,12 @@ init()
 {
 	mptcp_lib_ns_init ns1 ns2 ns_sbox
 
+	ip netns exec "$ns_sbox" nft -f - <<-EOF
+		add table inet recverr
+		add chain inet recverr in { type filter hook input priority 0; }
+		add rule inet recverr in tcp dport 12345 reject
+	EOF
+
 	local i
 	for i in $(seq 1 4); do
 		ip link add ns1eth$i netns "$ns1" type veth peer name ns2eth$i netns "$ns2"
-- 
2.55.0

