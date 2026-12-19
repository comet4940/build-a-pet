from PIL import Image
exec(open('pet.py').read().split('def make(')[0])   # reuse N, S, inside()
FILL=(255,170,90,255); LINE=(60,30,20,255); STRIPE=(214,112,40,255); PINK=(255,120,120,255)
WHITE=(255,255,255,255); BLUE=(110,190,255,255); TONGUE=(230,80,90,255); ZC=(200,220,255,255)
def base():
    im=Image.new('RGBA',(N,N),(0,0,0,0));px=im.load()
    for y in range(N):
        for x in range(N):
            if inside(x,y):
                edge=any(not inside(x+dx,y+dy) for dx,dy in((1,0),(-1,0),(0,1),(0,-1)))
                px[x,y]=LINE if edge else FILL
    for p in [(5,5),(5,6),(6,6),(5,7),(6,7),(7,8),(6,8),(25,6),(25,7),(24,7),(25,8),(24,8),(23,9),(24,9)]: px[p]=PINK
    for p in [(13,10),(13,11),(15,10),(15,11),(15,12),(17,10),(17,11),(4,16),(5,16),(4,18),(5,18),(25,16),(26,16),(25,18),(26,18)]: px[p]=STRIPE
    return im,px
def put(px,pts,c):
    for p in pts: px[p]=c
def nose(px): put(px,[(14,19),(15,19),(16,19),(15,20),(15,21)],LINE)
def cheeks(px): put(px,[(7,19),(8,19),(22,19),(23,19)],PINK)
def line_eyes(px): put(px,[(10,14),(10,15),(10,16),(20,14),(20,15),(20,16)],LINE)
M={}
def mood(f):
    M[f.__name__]=f; return f
@mood
def unimpressed(px):
    line_eyes(px);nose(px);cheeks(px);put(px,[(x,22) for x in range(10,21)],LINE)
@mood
def happy(px):   # as close as Mootoo gets: ^ ^ eyes and a smirk
    put(px,[(9,15),(10,14),(11,15),(19,15),(20,14),(21,15)],LINE);nose(px);cheeks(px)
    put(px,[(x,22) for x in range(10,19)]+[(19,21),(20,20)],LINE)
@mood
def hungry(px):  # dreaming of meme fruit: open mouth, drool
    line_eyes(px);nose(px);cheeks(px)
    put(px,[(13,22),(14,22),(16,22),(17,22),(12,23),(18,23),(12,24),(18,24),(13,25),(14,25),(15,25),(16,25),(17,25)],LINE)
    put(px,[(13,23),(14,23),(15,23),(16,23),(17,23),(13,24),(14,24),(16,24),(17,24)],(70,20,20,255))
    put(px,[(15,24),(14,24),(16,24)],TONGUE)
    put(px,[(19,25),(19,26),(19,27)],BLUE)
@mood
def sleepy(px):  # spacing out / asleep: closed eyes and Zzz
    put(px,[(9,15),(10,15),(11,15),(19,15),(20,15),(21,15)],LINE);nose(px);cheeks(px)
    put(px,[(x,22) for x in range(12,19)],LINE)
    put(px,[(11,2),(12,2),(13,2),(14,2),(15,2),(14,3),(13,4),(12,5),(11,6),(12,6),(13,6),(14,6),(15,6)],ZC)   # Z
    put(px,[(18,0),(19,0),(20,0),(21,0),(20,1),(19,2),(18,3),(19,3),(20,3),(21,3)],ZC)                        # small z
@mood
def scared(px):  # a spider! wide eyes, wobbly mouth, sweat drop
    put(px,[(9,13),(10,13),(11,13),(9,14),(11,14),(9,15),(10,15),(11,15),(19,13),(20,13),(21,13),(19,14),(21,14),(19,15),(20,15),(21,15)],LINE)
    put(px,[(10,14),(20,14)],WHITE);nose(px)
    put(px,[(10,23),(11,22),(12,22),(13,23),(14,23),(15,22),(16,22),(17,23),(18,23),(19,22),(20,22)],LINE)
    put(px,[(24,10),(24,11),(23,12),(24,12),(25,12),(23,13),(24,13),(25,13),(24,14)],BLUE)
tiles=[]
for name,f in M.items():
    im,px=base();f(px)
    big=im.resize((N*S,N*S),Image.NEAREST)
    for bgc,suf in [((0,0,0),'black'),((255,244,230),'cream')]:
        bg=Image.new('RGB',big.size,bgc);bg.paste(big,(0,0),big)
        bg.save(f'mootoo_{name}_{suf}.jpg',quality=95,subsampling=0)
        if suf=='black': tiles.append((name,bg))
sheet=Image.new('RGB',(len(tiles)*134+10,144),(40,40,40))
for i,(n,t) in enumerate(tiles): sheet.paste(t,(10+i*134,10))
sheet.resize((sheet.width*2,sheet.height*2),Image.NEAREST).save('mootoo_moods.png')
print([n for n,_ in tiles])
