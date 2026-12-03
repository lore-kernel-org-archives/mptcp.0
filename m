Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309645;
	b=v6IoNTQw1c7FDhiVPCBZ1/Z2HOTBQ43M2aar/Mp9YZFOLrVBvtSSneBp/Q6HYQGdnFHC
	 5+SaFA/91xYHoiCHnhw0tm+7eHCY2tJNrCdC/XNStPh1TCSufzWnO9Bx6ByHm/fvKFTkP
	 cSEVAqc0SS5gNtOjYJUjx5+nV7tWRbGp0qNX0x/Qu2xJrYcB1TpPNiSEZ6BeKCP3Td6+N
	 n1NbTj7OxDrlFJqjYWmi8T8mCGan4d4TWZxEkOBBukZqv1YavM2uWX0sYxakWM/gyJCq2
	 3aova9LR2gj/paL+av5o990cVRNPUM/rjbZwuy+L0oa3IAhM24C114Ye8R9/H/eRXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAUKUAtGC29U6nvGdVqGGaLbIrDAUqHnK0wg7JumrHA=;
	b=VNF7gi8xKNQOg7/9R5rgEQaEluRlLxZj/HXHlNN/ygVRI6YmKIB1XMeqsqLRIuYPp99v
	 VIXrojLArRfem7YKQjHLR1jowAR+nLI8I0aXrkSW8S9dL5a6T0Gcd5Nnn6sWew0v+9HDO
	 ZVOo7vtELyUgunoOCLXDgS6T2ZgVN23HgZFxb8bSLj8Kykrdb9/bu2/zvZOT/vHXegssh
	 S7nTWuJuCwZHAvqYnRPDSSPuMUnGnACaqgMZkWCN+XlA0BnRxepO6wli+LWVnC14B+ge5
	 mxiDSNRozTeWZ/H4USVfovhaF1cBunTt2eKFmLLhnpB2A+j+Oh36256DmjgGzaY3kZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0BK9XFt;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060DD606A32C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0BK9XFt
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04fab527eso109254325ad.0
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309644; x=1796914444; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAUKUAtGC29U6nvGdVqGGaLbIrDAUqHnK0wg7JumrHA=;
        b=S0BK9XFtj5Vyl1XmxhOZ4MqIyp0HftvJGIf8CUAG3tbI26NgDMi/Zk3oqs0Ey/gyF6
         a6eb1wzwWYRAdFxSnldQv/E2QkVijYq5PSzo7dseBa3MTIO3kI3idytXMedvkt63a4QU
         wfsAWRzQGwPV9B/Jrl+ecusqPPWZTX5ey0Fun6speFrJsvdIWOVJnwCTOOY3PgUX8jca
         DJclR9txxW1ch7cC67f6oXMkgepo+9nu/LO/6M54ySJe7aaeVoFw/D4nMRv6uE3SGWRh
         9thkrLwJpk7UJpwTTFSFagKk6qr4FoK0Cgv/NKnHnJTFtHKrzb65wgNwW+O5kyokzRIK
         9xSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309644; x=1796914444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wAUKUAtGC29U6nvGdVqGGaLbIrDAUqHnK0wg7JumrHA=;
        b=oofIy5EAaEyeGQVKT+ZBsF4gx10GoYqgiWmJVsPRwv5SPWh5IVKj67AIsi2lmNmxc6
         CYtY5AGKQoL/4bbg6VsTO9fLc/p0V3aFAvK7Q2iPmZ5MZSneJ+6LDOM6yjXtzDkX0tmg
         e7GEE/p2+QGMsTCL5IE5mkRV8QAGTbpg0CakKrT316ZB9dH/IKMkkNvctwRDixsmizIZ
         SmIEpkccZrn63X6RYb2/8fKp5mdMnNWyUY6UP/OXw5cbmEPoZKsbhD28jasJVdh4t36t
         AHEnI6wBZNdfUdd0rE0fB96DjC/ZCLFTdE/o1heDArHdBvSyV+M01fRIVZX392Dd1AEY
         y5bA==
X-Gm-Message-State: APuU4Z+9xMhnrb/VOAp1A19mXdpFXdPlB0NfcRO9feW+wvbch+kVy/at
	li1RID4ZBjoFyKxL+YMS3zfSh3phAoQlpKUpmqTyOgdhJgoDkU9vrlKlKU2VtDXyBH4=
X-Gm-Gg: AZFdTZd9lTrNtsPzdEliZzyOi7qt9WFNfZ6nI5WBh79yvVVVqtbSdKUDcclLqLnrk12
	0yvqpXVVLNm0A8cct+/7CzMlDeuv7glYqMWPRJh2n/w+aHpOMXPSlHEiVr3j4CBiaSByMvKavTD
	lbDYNIkCnH/Vl8pGyluAq8UbLhCZSWxrrJdFw8AlUQ+zKrnsTlt+w2pGuEZK7UbiaU0NIWdWMkW
	WKCIy2nLPnEtwdOw7FDY0brteqHrqfvVZDLJNhOFtz/Igcz6TpOonktZXuXsHboiVScPjmABITE
	XZT7+3nCGhGJ87tnG40flXMWMcDRP1GfwWA672xPQaXYvAB9KeEy7hA1CcCmCWsyiqRxYuXcuTC
	LO68tIoMSg3dug/OYdtUMn6u8yooc+mbJKknsudknoqea2xkaeR5WD1IhK7CdLKwcorJ0ylxB+c
	T73EB5hZun4trOOcmZLy+o4ikMddKwVyWHt+ZrP9hk2gpSXBDSLFEBCM95rGbho+Wrr9DJ+wdge
	H2r9VQgy5O83z0Jju5l2BhCmJI61A463bBKHYQie55hzrrEhIJkAucVThjWsaDEWMShvHHosX7V
	uRKPPOToJC1zhO0VqFVWCNV5Lw14xJh5L8JxrTqawL/IWceJdHuhzixHSTI8pwZE6XgTHPy8W6+
	Zda4s6FLgFjCRtq54MX6EarKBaCzmYmBrHTyGKPmYDl54goFLfGTXwrpP0fcO
X-Received: by 2002:a17:903:2f90:b0:2f0:2361:6da6 with SMTP id d9443c01a7336-2f03f1ea69bmr485591385ad.26.1796309644058;
        Thu, 03 Dec 2026 06:54:04 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm51299715ad.43.2026.12.03.06.54.02
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:54:03 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 2/2] selftests: mptcp: check the aggregate pacing rate across two paths
Date: Thu,  3 Dec 2026 22:53:21 +0800
Message-ID: <179630953226.20.8856777451271939865.mptcp-578-0002@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179630953225.20.4977913523988952504.mptcp-578-0000@gmail.com>
References: <179630953225.20.4977913523988952504.mptcp-578-0000@gmail.com>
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

Run the simultaneous-flows transfer over two 10-Mbit/s links with the
connector limited to 14 Mbit/s. Verify the transfer duration and check
that both egress interfaces carried data. Applying a separate cap of
14 Mbit/s to each path would allow a transfer near 20 Mbit/s.

Keep the existing transfer and payload checks, and skip the new case
when running against a kernel without connection-wide pacing support.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/578
Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
---
 .../selftests/net/mptcp/mptcp_connect.c       | 18 +++++--
 .../selftests/net/mptcp/simult_flows.sh       | 50 ++++++++++++++++++-
 2 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_connect.c b/tools/testing/selftests/net/mptcp/mptcp_connect.c
index 178d98d91fea..9a32dcc31160 100644
--- a/tools/testing/selftests/net/mptcp/mptcp_connect.c
+++ b/tools/testing/selftests/net/mptcp/mptcp_connect.c
@@ -68,6 +68,7 @@ static const char *cfg_port	= "12000";
 static int cfg_sock_proto	= IPPROTO_MPTCP;
 static int pf = AF_INET;
 static int cfg_sndbuf;
+static int cfg_pacing_rate;
 static int cfg_rcvbuf;
 static bool cfg_join;
 static bool cfg_remove;
@@ -110,10 +111,12 @@ static struct cfg_sockopt_types cfg_sockopt_types;
 
 static void die_usage(void)
 {
-	fprintf(stderr, "Usage: mptcp_connect [-6] [-c cmsg] [-f offset] [-i file] [-I num] [-j] [-l] "
-		"[-m mode] [-M mark] [-o option] [-p port] [-P mode] [-r num] [-R num] "
-		"[-s MPTCP|TCP] [-S num] [-t num] [-T num] [-w sec] connect_address\n");
+	fprintf(stderr, "Usage: mptcp_connect [-6] [-a rate] [-c cmsg] [-f offset] [-i file]\n"
+		"       [-I num] [-j] [-l] [-m mode] [-M mark] [-o option] [-p port] [-P mode]\n"
+		"       [-r num] [-R num] [-s MPTCP|TCP] [-S num] [-t num] [-T num] [-w sec]\n"
+		"       connect_address\n");
 	fprintf(stderr, "\t-6 use ipv6\n");
+	fprintf(stderr, "\t-a rate -- set connector SO_MAX_PACING_RATE in bytes/second\n");
 	fprintf(stderr, "\t-c cmsg -- test cmsg type <cmsg>\n");
 	fprintf(stderr, "\t-f offset -- stop the I/O after receiving and sending the specified amount "
 		"of bytes. If there are unread bytes in the receive queue, that will cause a MPTCP "
@@ -394,6 +397,10 @@ static int sock_connect_mptcp(const char * const remoteaddr,
 
 		SOCK_TEST_TCPULP(sock, proto);
 
+		if (cfg_pacing_rate && setsockopt(sock, SOL_SOCKET, SO_MAX_PACING_RATE,
+						  &cfg_pacing_rate, sizeof(cfg_pacing_rate)))
+			xerror("SO_MAX_PACING_RATE: %m\n");
+
 		if (cfg_mark)
 			set_mark(sock, cfg_mark);
 
@@ -1516,7 +1523,7 @@ static void parse_opts(int argc, char **argv)
 {
 	int c;
 
-	while ((c = getopt(argc, argv, "6c:f:hi:I:jlm:M:o:p:P:r:R:s:S:t:T:w:")) != -1) {
+	while ((c = getopt(argc, argv, "6a:c:f:hi:I:jlm:M:o:p:P:r:R:s:S:t:T:w:")) != -1) {
 		switch (c) {
 		case 'f':
 			cfg_truncate = atoi(optarg);
@@ -1573,6 +1580,9 @@ static void parse_opts(int argc, char **argv)
 		case 'm':
 			cfg_mode = parse_mode(optarg);
 			break;
+		case 'a':
+			cfg_pacing_rate = parse_int(optarg);
+			break;
 		case 'S':
 			cfg_sndbuf = parse_int(optarg);
 			break;
diff --git a/tools/testing/selftests/net/mptcp/simult_flows.sh b/tools/testing/selftests/net/mptcp/simult_flows.sh
index 3ea3d1efe32e..d4a6bda0e3a2 100755
--- a/tools/testing/selftests/net/mptcp/simult_flows.sh
+++ b/tools/testing/selftests/net/mptcp/simult_flows.sh
@@ -128,11 +128,19 @@ setup()
 	grep -q ' kmemleak_init$\| lockdep_init$\| kasan_init$\| prove_locking$' /proc/kallsyms && slack=$((slack+550))
 }
 
+get_tx_bytes()
+{
+	ip netns exec "$ns1" cat "/sys/class/net/$1/statistics/tx_bytes"
+}
+
 do_transfer()
 {
 	local cin=$1
 	local sin=$2
 	local max_time=$3
+	local rate=${4:-0}
+	local pacing_opts=()
+	local start end elapsed min_time tx1 tx2
 	local port
 	port=$((10000+MPTCP_LIB_TEST_COUNTER))
 
@@ -170,8 +178,14 @@ do_transfer()
 
 	mptcp_lib_wait_local_port_listen "${ns3}" "${port}"
 
+	if ((rate)); then
+		pacing_opts=(-a "$rate")
+		tx1=$(get_tx_bytes ns1eth1)
+		tx2=$(get_tx_bytes ns1eth2)
+		start=$(date +%s%N)
+	fi
 	ip netns exec ${ns1} \
-		./mptcp_connect -jt ${timeout_poll} -p $port -T $max_time \
+		./mptcp_connect -jt ${timeout_poll} -p $port -T $max_time "${pacing_opts[@]}" \
 			10.0.3.3 < "$cin" > "$cout" &
 	local cpid=$!
 
@@ -184,6 +198,23 @@ do_transfer()
 	wait $spid
 	local rets=$?
 
+	if ((rate)); then
+		end=$(date +%s%N)
+		elapsed=$(((end - start) / 1000000))
+		# Allow one GSO burst and timer jitter at the endpoints.
+		min_time=$((size * 1000 / rate * 90 / 100))
+		if ((elapsed < min_time)); then
+			mptcp_lib_print_err "pacing: ${elapsed}ms, minimum ${min_time}ms"
+			retc=1
+		fi
+		tx1=$(($(get_tx_bytes ns1eth1) - tx1))
+		tx2=$(($(get_tx_bytes ns1eth2) - tx2))
+		if ((tx1 < 65536 || tx2 < 65536)); then
+			mptcp_lib_print_err "path byte counts too low: $tx1 and $tx2"
+			retc=1
+		fi
+	fi
+
 	if kill -0 $timeout_pid; then
 		# Finished before the timeout: kill the background job
 		mptcp_lib_kill_group_wait $timeout_pid
@@ -309,6 +340,23 @@ done
 setup
 mptcp_lib_subtests_last_ts_reset
 run_test 10 10 0 0  20 20 "balanced bwidth"
+
+# Keep the two 10-Mbit/s paths from the previous test. A 14-Mbit/s
+# connection cap leaves room to use both while exposing independent caps.
+msg="aggregate pacing rate"
+mptcp_lib_print_title "$msg"
+if mptcp_lib_kallsyms_has 'mptcp_pacing_account$'; then
+	do_transfer "$large" "$small" "$((timeout_poll * 1000))" 1750000
+	rc=$?
+	mptcp_lib_result_code "$rc" "$msg"
+	if ((rc)); then
+		ret=$rc
+		((bail)) && exit "$ret"
+	fi
+else
+	mptcp_lib_pr_skip
+	mptcp_lib_result_skip "$msg"
+fi
 run_test 10 10 1 25 20 50 "balanced bwidth with unbalanced delay"
 
 # we still need some additional infrastructure to pass the following test-cases
