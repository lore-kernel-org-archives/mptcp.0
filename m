Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798101500;
	b=Hiio3L3KLgVNhdwzXZI5K6vEP4phrH2gSNHeN8QoucHlGC6LGq3WeTxHgmKHg3FUgCV6
	 0eUWbe+bkbYWJQuuO0UwnCjq0QxcuX74vNnWSQ4ruAfttxgJmILEdciJ5cJKKE5UDXAxG
	 7NqpdbTI5ZBYc5zwTHCuaFukiPl2ZsDsEnP6KVCoq5jDRaHheFNyuZ276IhE8ufTYLtiv
	 eJ//UL5cQGNLleXQIXgSyzHV+Ss4Ar5gyeqZ5t7n027pVe+5E4ARTV07o/aWOf+vWD+as
	 9Z85IU9SVOWlZiD2FhRIHQkik437FCwNG5IKvbASIz0E7CHTOAAc0OP7Zbde+QVevIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101500;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Hd9xWj3W9OrjvLpOwmmH2OcY0QBvZUQluwHiLqCNbmA=;
	b=uz/ma3pgUMIB9ZfOmA6aDGMtSAyvDSKI95kcIG5FaGmRNN0XU9HmHObNbGsca+3ydQif
	 ytQV+cim1EnqT92TRdh9VbBPMAyOfjmrumZSB+mWNa1RoeNawYWy3H5PQOKsawcKL4nRb
	 FuAaOxMwj9ZadmvvK6gbs8LpyjHuM2cpVtNm+mqU+GBXD0Gn1io9CsBxQ8Ju8iYGZdd4Y
	 5/fytbsbEh0PDYhFGcOcA+JeL/AReDh5ngbRuRcL3V+SHUXVoPqa69fV756mm3ZdsitOc
	 caR8KVYsL9Jx351N+aY6oEGSDrL3/vDlAi0/o1BWEhqgvlVgvQIu/G794s2qEFSgDEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mpiricsoftware.com;
	spf=pass smtp.mailfrom=mpiricsoftware.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D73606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mpiricsoftware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mpiricsoftware.com
ARC-Seal: i=1; a=rsa-sha256; t=1798101498; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=oAkLo0xxV10Se+TeOmUIyuemcLg+j0gU0DlmtFQ3pBgEFaIztEOd+dcGOc3EiMoAIlp3Zbm22uE87iLjqq3CeQdAZ+l7ei9p3apEGmZTsSj4RN9AffIDvQjswLoKzanxgvi7L/3W1q+fcKRFUuCaFyz6bg1bm/t+GTtHGmrsYQo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798101498; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Hd9xWj3W9OrjvLpOwmmH2OcY0QBvZUQluwHiLqCNbmA=; 
	b=m0dFGNMLCSyKqK3czXgBarMA/X8qlEp6mzkGTvp45sCYp39R5u0dszSOmo6jKdwjbRQCG6csBGgSoK8Mern5m0akP+f6EQP0gxZFZpkqSstdUHtzXVveKiPyEPd81cTgBgLp9H8dz6q33grog7B1DTsOefsbEYOzw2ncYb4dNiM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=mpiricsoftware.com;
	spf=pass  smtp.mailfrom=kalpan.jani@mpiricsoftware.com;
	dmarc=pass header.from=<kalpan.jani@mpiricsoftware.com>
DKIM-Signature: a=rsa-sha256; b=dQtmbug0JJafXppknmJRF1xg6GHcMR3tFulzfrrpG1oxerQnXPdSiN2tFayd3rWhl3OsFsGJdBBorRHfATC+fRRFrCpf0ANrFdrXIbT7O1mCEx7AId/UkbX/+Pw13vGth7Fl147QsALmsx6Qg94NMUd1BcRMhftlpNNLZut2YPE=; c=relaxed/relaxed; s=mpiric; d=mpiricsoftware.com; v=1; bh=Hd9xWj3W9OrjvLpOwmmH2OcY0QBvZUQluwHiLqCNbmA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798101496671466.3455636897028;
	Thu, 24 Dec 2026 00:38:16 -0800 (PST)
From: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
To: mptcp@lists.linux.dev
Cc: shardul.b@mpiricsoftware.com,
	janak@mpiric.us,
	kalpanjani009@gmail.com,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>
Subject: [PATCH mptcp-next v10 2/2] selftests: mptcp: bpf: exercise the subflow avoid flag
Date: Thu, 24 Dec 2026 14:07:32 +0530
Message-ID: <20261224083732.3480622-3-kalpan.jani@mpiricsoftware.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
References: <20261224083732.3480622-1-kalpan.jani@mpiricsoftware.com>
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
X-ZohoMailClient: External

Add a BPF scheduler selftest for scheduler-controlled subflow
avoidance.

Verify the selected paths using MPTCP_FULL_INFO statistics and
check that traffic is sent over the preferred subflow while the
avoided subflow carries no data.

Signed-off-by: Kalpan Jani <kalpan.jani@mpiricsoftware.com>
---
 tools/testing/selftests/bpf/network_helpers.c | 168 +++++++++++++++++-
 tools/testing/selftests/bpf/network_helpers.h |  16 ++
 .../testing/selftests/bpf/prog_tests/mptcp.c  |  76 ++++++--
 .../selftests/bpf/progs/mptcp_bpf_avoid.c     |  74 ++++++++
 4 files changed, 314 insertions(+), 20 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c

diff --git a/tools/testing/selftests/bpf/network_helpers.c b/tools/testing/selftests/bpf/network_helpers.c
index 70c6e4271ca1e..2a80f2a4249b5 100644
--- a/tools/testing/selftests/bpf/network_helpers.c
+++ b/tools/testing/selftests/bpf/network_helpers.c
@@ -3,6 +3,8 @@
 
 #include <errno.h>
 #include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
 #include <stdio.h>
 #include <string.h>
 #include <unistd.h>
@@ -10,6 +12,7 @@
 
 #include <arpa/inet.h>
 #include <sys/mount.h>
+#include <sys/socket.h>
 #include <sys/stat.h>
 #include <sys/types.h>
 #include <sys/un.h>
@@ -22,8 +25,12 @@
 
 #include <linux/ip.h>
 #include <netinet/udp.h>
-#include <netinet/tcp.h>
 #include <net/if.h>
+#include "../../../../include/uapi/linux/mptcp.h"
+
+#ifndef SOL_MPTCP
+#define SOL_MPTCP 284
+#endif
 
 #include "bpf_util.h"
 #include "network_helpers.h"
@@ -646,10 +653,65 @@ int get_socket_local_port(int sock_fd)
 	return -1;
 }
 
+/* Kernel TCP_INFO layout through tcpi_bytes_sent. */
+struct mptcp_tcp_info {
+	__u8 tcpi_state;
+	__u8 tcpi_ca_state;
+	__u8 tcpi_retransmits;
+	__u8 tcpi_probes;
+	__u8 tcpi_backoff;
+	__u8 tcpi_options;
+	__u8 tcpi_snd_wscale : 4, tcpi_rcv_wscale : 4;
+	__u8 tcpi_delivery_rate_app_limited : 1,
+	     tcpi_fastopen_client_fail : 2;
+	__u32 tcpi_rto;
+	__u32 tcpi_ato;
+	__u32 tcpi_snd_mss;
+	__u32 tcpi_rcv_mss;
+	__u32 tcpi_unacked;
+	__u32 tcpi_sacked;
+	__u32 tcpi_lost;
+	__u32 tcpi_retrans;
+	__u32 tcpi_fackets;
+	__u32 tcpi_last_data_sent;
+	__u32 tcpi_last_ack_sent;
+	__u32 tcpi_last_data_recv;
+	__u32 tcpi_last_ack_recv;
+	__u32 tcpi_pmtu;
+	__u32 tcpi_rcv_ssthresh;
+	__u32 tcpi_rtt;
+	__u32 tcpi_rttvar;
+	__u32 tcpi_snd_ssthresh;
+	__u32 tcpi_snd_cwnd;
+	__u32 tcpi_advmss;
+	__u32 tcpi_reordering;
+	__u32 tcpi_rcv_rtt;
+	__u32 tcpi_rcv_space;
+	__u32 tcpi_total_retrans;
+	__u64 tcpi_pacing_rate;
+	__u64 tcpi_max_pacing_rate;
+	__u64 tcpi_bytes_acked;
+	__u64 tcpi_bytes_received;
+	__u32 tcpi_segs_out;
+	__u32 tcpi_segs_in;
+	__u32 tcpi_notsent_bytes;
+	__u32 tcpi_min_rtt;
+	__u32 tcpi_data_segs_in;
+	__u32 tcpi_data_segs_out;
+	__u64 tcpi_delivery_rate;
+	__u64 tcpi_busy_time;
+	__u64 tcpi_rwnd_limited;
+	__u64 tcpi_sndbuf_limited;
+	__u32 tcpi_delivered;
+	__u32 tcpi_delivered_ce;
+	__u64 tcpi_bytes_sent;
+};
+
 struct send_recv_arg {
 	int		fd;
 	uint32_t	bytes;
 	int		stop;
+	struct mptcp_test_stats *stats;
 };
 
 static void *send_recv_server(void *arg)
@@ -691,22 +753,92 @@ static void *send_recv_server(void *arg)
 	}
 
 done:
-	if (fd >= 0)
+	if (fd >= 0) {
+		if (a->stats && !err) {
+			struct mptcp_full_info mfi = {};
+			struct mptcp_subflow_info sfinfo[MAX_MPTCP_TEST_SUBFLOWS] = {};
+			struct mptcp_tcp_info tcp_info[MAX_MPTCP_TEST_SUBFLOWS] = {};
+
+			size_t tcp_info_size = offsetof(struct mptcp_tcp_info, tcpi_bytes_sent) +
+
+				       sizeof(tcp_info[0].tcpi_bytes_sent);
+			socklen_t optlen = sizeof(mfi);
+			unsigned int i;
+
+			mfi.size_tcpinfo_user = sizeof(tcp_info[0]);
+			mfi.size_sfinfo_user = sizeof(sfinfo[0]);
+			mfi.size_arrays_user = MAX_MPTCP_TEST_SUBFLOWS;
+			mfi.subflow_info = (uintptr_t)sfinfo;
+			mfi.tcp_info = (uintptr_t)tcp_info;
+
+			if (getsockopt(fd, SOL_MPTCP, MPTCP_FULL_INFO,
+				       &mfi, &optlen)) {
+				int saved_errno = errno;
+
+				err = -saved_errno;
+			} else if (mfi.num_subflows > MAX_MPTCP_TEST_SUBFLOWS) {
+				err = -E2BIG;
+			} else if (mfi.size_tcpinfo_kernel < tcp_info_size ||
+				   mfi.size_sfinfo_kernel < sizeof(sfinfo[0])) {
+				err = -EINVAL;
+			} else {
+				a->stats->num_subflows = mfi.num_subflows;
+
+				for (i = 0; i < mfi.num_subflows; i++) {
+					struct mptcp_subflow_test_stats *stats =
+						&a->stats->subflows[i];
+					int family = sfinfo[i].addrs.sa_family;
+
+					switch (family) {
+					case AF_INET:
+						memcpy(&stats->local_addr,
+						       &sfinfo[i].addrs.sin_local,
+						       sizeof(struct sockaddr_in));
+						memcpy(&stats->remote_addr,
+						       &sfinfo[i].addrs.sin_remote,
+						       sizeof(struct sockaddr_in));
+						break;
+					case AF_INET6:
+						memcpy(&stats->local_addr,
+						       &sfinfo[i].addrs.sin6_local,
+						       sizeof(struct sockaddr_in6));
+						memcpy(&stats->remote_addr,
+						       &sfinfo[i].addrs.sin6_remote,
+						       sizeof(struct sockaddr_in6));
+						break;
+					default:
+						err = -EAFNOSUPPORT;
+						break;
+					}
+
+					if (err)
+						break;
+
+					stats->bytes_sent = tcp_info[i].tcpi_bytes_sent;
+				}
+			}
+		}
+
 		close(fd);
+	}
+
 	if (err) {
 		WRITE_ONCE(a->stop, 1);
 		return ERR_PTR(err);
 	}
+
 	return NULL;
 }
 
-int send_recv_data(int lfd, int fd, uint32_t total_bytes)
+static int __send_recv_data(int lfd, int fd, uint32_t total_bytes,
+			    struct mptcp_test_stats *stats)
 {
 	ssize_t nr_recv = 0, bytes = 0;
 	struct send_recv_arg arg = {
 		.fd	= lfd,
 		.bytes	= total_bytes,
 		.stop	= 0,
+		.stats	= stats,
 	};
 	pthread_t srv_thread;
 	void *thread_ret;
@@ -739,15 +871,37 @@ int send_recv_data(int lfd, int fd, uint32_t total_bytes)
 	}
 
 	WRITE_ONCE(arg.stop, 1);
-	pthread_join(srv_thread, &thread_ret);
-	if (IS_ERR(thread_ret)) {
-		log_err("Failed in thread_ret %ld", PTR_ERR(thread_ret));
-		err = err ? : PTR_ERR(thread_ret);
+	{
+		int join_err;
+
+		join_err = pthread_join(srv_thread, &thread_ret);
+		if (join_err) {
+			log_err("Failed to join server thread: %d", join_err);
+			err = err ? : -join_err;
+		} else if (IS_ERR(thread_ret)) {
+			log_err("Failed in thread_ret %ld", PTR_ERR(thread_ret));
+			err = err ? : PTR_ERR(thread_ret);
+		}
 	}
 
 	return err;
 }
 
+int send_recv_data(int lfd, int fd, uint32_t total_bytes)
+{
+	return __send_recv_data(lfd, fd, total_bytes, NULL);
+}
+
+int send_recv_data_with_mptcp_stats(int lfd, int fd, uint32_t total_bytes,
+				    struct mptcp_test_stats *stats)
+{
+	if (!stats)
+		return -EINVAL;
+
+	memset(stats, 0, sizeof(*stats));
+	return __send_recv_data(lfd, fd, total_bytes, stats);
+}
+
 int tc_prog_attach(const char *dev, int ingress_fd, int egress_fd)
 {
 	int ifindex, ret;
diff --git a/tools/testing/selftests/bpf/network_helpers.h b/tools/testing/selftests/bpf/network_helpers.h
index c7a1fd119e377..8f23528672e1c 100644
--- a/tools/testing/selftests/bpf/network_helpers.h
+++ b/tools/testing/selftests/bpf/network_helpers.h
@@ -102,6 +102,22 @@ struct nstoken;
 struct nstoken *open_netns(const char *name);
 void close_netns(struct nstoken *token);
 int send_recv_data(int lfd, int fd, uint32_t total_bytes);
+
+#define MAX_MPTCP_TEST_SUBFLOWS 8
+
+struct mptcp_subflow_test_stats {
+	struct sockaddr_storage local_addr;
+	struct sockaddr_storage remote_addr;
+	__u64 bytes_sent;
+};
+
+struct mptcp_test_stats {
+	__u32 num_subflows;
+	struct mptcp_subflow_test_stats subflows[MAX_MPTCP_TEST_SUBFLOWS];
+};
+
+int send_recv_data_with_mptcp_stats(int lfd, int fd, uint32_t total_bytes,
+				    struct mptcp_test_stats *stats);
 int make_netns(const char *name);
 int remove_netns(const char *name);
 
diff --git a/tools/testing/selftests/bpf/prog_tests/mptcp.c b/tools/testing/selftests/bpf/prog_tests/mptcp.c
index d77c9f8c53c75..b0ce54486b54f 100644
--- a/tools/testing/selftests/bpf/prog_tests/mptcp.c
+++ b/tools/testing/selftests/bpf/prog_tests/mptcp.c
@@ -3,6 +3,7 @@
 /* Copyright (c) 2022, SUSE. */
 
 #include <linux/const.h>
+#include <arpa/inet.h>
 #include <netinet/in.h>
 #include <test_progs.h>
 #include <unistd.h>
@@ -18,6 +19,7 @@
 #include "mptcp_bpf_rr.skel.h"
 #include "mptcp_bpf_red.skel.h"
 #include "mptcp_bpf_burst.skel.h"
+#include "mptcp_bpf_avoid.skel.h"
 
 #define NS_TEST "mptcp_ns"
 #define ADDR_1	"10.0.1.1"
@@ -648,20 +650,37 @@ static int sched_init(char *flags, char *sched)
 	return -1;
 }
 
-static int ss_search(char *src, char *dst, char *port, char *keyword)
+static bool has_bytes_sent_on_path(const struct mptcp_test_stats *stats,
+				   const char *src, const char *dst)
 {
-	return SYS_NOFAIL("ip netns exec %s ss -enita src %s dst %s %s %d | grep -q '%s'",
-			  NS_TEST, src, dst, port, PORT_1, keyword);
-}
+	struct in_addr expected_src, expected_dst;
+	unsigned int i;
+
+	if (inet_pton(AF_INET, src, &expected_src) != 1 ||
+	    inet_pton(AF_INET, dst, &expected_dst) != 1)
+		return false;
+
+	for (i = 0; i < stats->num_subflows; i++) {
+		const struct sockaddr_in *sin_local =
+			(const struct sockaddr_in *)&stats->subflows[i].local_addr;
+		const struct sockaddr_in *sin_remote =
+			(const struct sockaddr_in *)&stats->subflows[i].remote_addr;
+
+		if (sin_local->sin_family == AF_INET &&
+		    sin_remote->sin_family == AF_INET &&
+		    sin_local->sin_addr.s_addr == expected_src.s_addr &&
+		    sin_remote->sin_addr.s_addr == expected_dst.s_addr &&
+		    stats->subflows[i].bytes_sent > 0)
+			return true;
+	}
 
-static int has_bytes_sent(char *dst)
-{
-	return ss_search(ADDR_1, dst, "sport", "bytes_sent:");
+	return false;
 }
 
 static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 {
 	struct timespec start, end;
+	struct mptcp_test_stats stats = {};
 	int server_fd, client_fd;
 	unsigned int delta_ms;
 
@@ -676,8 +695,9 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 	if (clock_gettime(CLOCK_MONOTONIC, &start) < 0)
 		goto fail;
 
-	if (!ASSERT_OK(send_recv_data(server_fd, client_fd, total_bytes),
-		       "send_recv_data"))
+	if (!ASSERT_OK(send_recv_data_with_mptcp_stats(server_fd, client_fd,
+						       total_bytes, &stats),
+		       "send_recv_data_with_mptcp_stats"))
 		goto fail;
 
 	if (clock_gettime(CLOCK_MONOTONIC, &end) < 0)
@@ -686,14 +706,30 @@ static void send_data_and_verify(char *sched, bool addr1, bool addr2)
 	delta_ms = (end.tv_sec - start.tv_sec) * 1000 + (end.tv_nsec - start.tv_nsec) / 1000000;
 	printf("%s: %u ms\n", sched, delta_ms);
 
+	if (!ASSERT_GE(stats.num_subflows, 2, "two subflows established")) {
+		close(client_fd);
+		goto fail;
+	}
+
+	if (!ASSERT_LE(stats.num_subflows, MAX_MPTCP_TEST_SUBFLOWS,
+		       "subflow count within stats capacity")) {
+		close(client_fd);
+		goto fail;
+	}
+
 	if (addr1)
-		CHECK(has_bytes_sent(ADDR_1), sched, "should have bytes_sent on addr1\n");
+		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
+		      "should have bytes_sent on addr1\n");
 	else
-		CHECK(!has_bytes_sent(ADDR_1), sched, "shouldn't have bytes_sent on addr1\n");
+		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_1), sched,
+		      "shouldn't have bytes_sent on addr1\n");
+
 	if (addr2)
-		CHECK(has_bytes_sent(ADDR_2), sched, "should have bytes_sent on addr2\n");
+		CHECK(!has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
+		      "should have bytes_sent on addr2\n");
 	else
-		CHECK(!has_bytes_sent(ADDR_2), sched, "shouldn't have bytes_sent on addr2\n");
+		CHECK(has_bytes_sent_on_path(&stats, ADDR_1, ADDR_2), sched,
+		      "shouldn't have bytes_sent on addr2\n");
 
 	close(client_fd);
 fail:
@@ -820,6 +856,18 @@ static void test_burst(void)
 	mptcp_bpf_burst__destroy(skel);
 }
 
+static void test_avoid(void)
+{
+	struct mptcp_bpf_avoid *skel;
+
+	skel = mptcp_bpf_avoid__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load: avoid"))
+		return;
+
+	test_bpf_sched(skel->maps.avoid, "avoid", WITH_DATA, WITHOUT_DATA);
+	mptcp_bpf_avoid__destroy(skel);
+}
+
 void test_mptcp(void)
 {
 	if (test__start_subtest("base"))
@@ -842,4 +890,6 @@ void test_mptcp(void)
 		test_red();
 	if (test__start_subtest("burst"))
 		test_burst();
+	if (test__start_subtest("avoid"))
+		test_avoid();
 }
diff --git a/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
new file mode 100644
index 0000000000000..1eb39d8cfe013
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/mptcp_bpf_avoid.c
@@ -0,0 +1,74 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026, MPTCP. */
+
+#include "mptcp_bpf.h"
+#include <bpf/bpf_tracing.h>
+
+extern bool mptcp_subflow_active(struct mptcp_subflow_context *subflow) __ksym;
+extern void mptcp_subflow_set_avoid(struct mptcp_subflow_context *subflow,
+				    u32 avoid) __ksym;
+
+char _license[] SEC("license") = "GPL";
+
+struct mptcp_avoid_storage {
+	bool avoid_marked;
+};
+
+struct {
+	__uint(type, BPF_MAP_TYPE_SK_STORAGE);
+	__uint(map_flags, BPF_F_NO_PREALLOC);
+	__type(key, int);
+	__type(value, struct mptcp_avoid_storage);
+} mptcp_avoid_map SEC(".maps");
+
+SEC("struct_ops")
+void BPF_PROG(mptcp_sched_avoid_init, struct mptcp_sock *msk)
+{
+	bpf_sk_storage_get(&mptcp_avoid_map, msk, 0,
+			   BPF_LOCAL_STORAGE_GET_F_CREATE);
+}
+
+SEC("struct_ops")
+void BPF_PROG(mptcp_sched_avoid_release, struct mptcp_sock *msk)
+{
+	bpf_sk_storage_delete(&mptcp_avoid_map, msk);
+}
+
+SEC("struct_ops")
+int BPF_PROG(bpf_avoid_get_send, struct mptcp_sock *msk)
+{
+	struct mptcp_subflow_context *subflow;
+	struct mptcp_avoid_storage *ptr;
+	bool scheduled = false;
+
+	ptr = bpf_sk_storage_get(&mptcp_avoid_map, msk, 0,
+				 BPF_LOCAL_STORAGE_GET_F_CREATE);
+	if (!ptr)
+		return -1;
+
+	bpf_for_each(mptcp_subflow, subflow, (struct sock *)msk) {
+		/*
+		 * ADDR_2 is the peer's additional endpoint (ID 1).
+		 * Avoid it independently of iterator ordering.
+		 */
+		if (subflow->remote_id == 1 && !ptr->avoid_marked) {
+			mptcp_subflow_set_avoid(subflow, 42);
+			ptr->avoid_marked = true;
+		}
+
+		if (mptcp_subflow_active(subflow)) {
+			mptcp_subflow_set_scheduled(subflow, true);
+			scheduled = true;
+		}
+	}
+
+	return scheduled ? 0 : -1;
+}
+
+SEC(".struct_ops.link")
+struct mptcp_sched_ops avoid = {
+	.init		= (void *)mptcp_sched_avoid_init,
+	.release	= (void *)mptcp_sched_avoid_release,
+	.get_send	= (void *)bpf_avoid_get_send,
+	.name		= "bpf_avoid",
+};
-- 
2.43.0

